--[[
    LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL - a que ritmo corre cada cosa y que se recuerda.

    El original engancha 67 funciones a OnTick. Aca hay un solo enganche que las llama en el mismo orden; las que solo
    trabajan en la noche libre ni se llaman antes. La tabla de la historia, que piden cientos de veces, se busca una vez.
]]

require "LXLH_Core"
require "LH1993_AGuard"
LXLH.wakeHelpers() -- antes de enganchar nada: si no, tambien dormiria lo nuestro

-- =====================================================================
-- Un solo reloj
-- =====================================================================

local now, story = 0, nil

-- Lo primero que preguntan es si la noche libre empezo, y si no, no hacen nada: antes de esa hora no se las llama.
-- Las demas llevan su cuenta de cuadros o de tiempo: se llaman siempre, para que todo pase en el mismo momento que en el original.
local FREE = { LH1993_Army_1 = true, LH1993_Ways_1 = true, LH1993_Chance_1 = true, LH1993_Again_1 = true }

local tasks, count, told = {}, {}, {}

function LXLH.tick(file, fn)
    count[file] = (count[file] or 0) + 1
    local id = file .. "_" .. count[file]
    tasks[#tasks + 1] = { id = id, fn = fn, free = FREE[id] == true }
end

function LXLH.tasks() return tasks end

local function run(task)
    local ok, err = pcall(task.fn)
    if not ok and not told[task.id] then
        told[task.id] = true
        LXLH.log(task.id .. ": " .. tostring(err))
    end
end

function LXLH.beat()
    now = getTimestampMs()
    story = LXLH.fresh()
    local free = story.boom ~= nil and story.boom.st == "free"
    for _, task in ipairs(tasks) do
        if free or not task.free then run(task) end
    end
end
Events.OnTick.Add(LXLH.beat)

-- La tabla de la historia se pide cientos de veces por cuadro: se busca una vez.
local kept = nil
function LXLH.fresh()
    kept = ModData.getOrCreate("LH1993_Story")
    return kept
end
function LXLH.story() return kept or LXLH.fresh() end

-- =====================================================================
-- Las luces
-- =====================================================================

-- El original corre los reflectores cada 130 ms y las ventanas cada 180. Cada luz que se saca o se pone obliga al juego a
-- recalcular la iluminacion de todo lo cargado, y en pantalla partida para las dos vistas.
LXLH.SWEEP = 450

local REACH = 46
local spots, spotsAt = {}, -1

-- Donde esta cada uno: se pregunta una vez por cuadro.
local function where()
    if spotsAt == now and now ~= 0 then return spots end
    spots, spotsAt = {}, now
    for _, p in ipairs(LXLH.everyone()) do
        spots[#spots + 1] = { x = p:getX(), y = p:getY(), z = math.floor(p:getZ() + 0.3), num = p:getPlayerNum(), p = p }
    end
    if #spots == 0 and LXLH.main() then
        local p = LXLH.main()
        spots[1] = { x = p:getX(), y = p:getY(), z = math.floor(p:getZ() + 0.3), num = 0, p = p }
    end
    return spots
end

-- La lampara q = { x, y, piso } le queda cerca a alguno.
function LXLH.around(q, r)
    for _, s in ipairs(where()) do
        if q[3] == s.z and math.abs(q[1] - s.x) <= r and math.abs(q[2] - s.y) <= r then return true end
    end
    return false
end

-- Cuantas lamparas a la vez: con cada uno en un piso, la mitad mas.
function LXLH.most(n)
    local l = where()
    for i = 2, #l do if l[i].z ~= l[1].z then return math.floor(n * 1.5) end end
    return n
end

-- La mancha de un reflector en x, y: la ve alguno, que esta afuera o mirando por una ventana.
local ROUND = { { 0, 0 }, { 5, 0 }, { -5, 0 }, { 0, 5 }, { 0, -5 } }

function LXLH.inSight(cell, x, y)
    if cell:getGridSquare(x, y, 0) == nil then return false end
    for _, s in ipairs(where()) do
        if math.abs(x - s.x) < REACH and math.abs(y - s.y) < REACH then
            local here = s.p:getCurrentSquare()
            if here and here:isOutside() then return true end
            for _, d in ipairs(ROUND) do
                local g = cell:getGridSquare(x + d[1], y + d[2], 0)
                if g and g:isCanSee(s.num) then return true end
            end
        end
    end
    return false
end

function LXLH.calm() if lxlh_calmLights then lxlh_calmLights() end end

-- =====================================================================
-- El camino a un objetivo
-- =====================================================================

-- Buscar el camino son unos 4 segundos de trabajo en cada cuadro, y si no hay por donde llegar el original empieza de nuevo
-- apenas termina, para siempre. La primera vez espera lo mismo; despues, cada vez el doble, hasta 12 segundos.
function LXLH.patience(goal) return math.min(12000, 3000 * 2 ^ (goal.lxTries or 0)) end
function LXLH.tryAgain(goal) goal.lxTries = (goal.lxTries or 0) + 1 end

-- =====================================================================
-- Textos cortados en renglones
-- =====================================================================

local lines, held = {}, 0

-- Lo mismo que cortaria el original con ese texto, letra y ancho; el resultado no se modifica en ningun lado.
function LXLH.wrap(cut, text, font, width)
    local key = tostring(font) .. "|" .. math.floor(width) .. "|" .. text
    local out = lines[key]
    if out then return out end
    if held > 200 then lines, held = {}, 0 end
    out = cut(text, font, width)
    lines[key], held = out, held + 1
    return out
end

-- =====================================================================
-- Las imagenes de las escenas
-- =====================================================================

-- Carpetas que solo usan las escenas. Las demas (caras, reloj, cuaderno) hacen falta todo el tiempo.
local BIG = {
    LH1993_Cine = true, LH1993_Climb = true, LH1993_Intro = true, LH1993_Convoy = true, LH1993_Tools = true,
    LH1993_Spy = true, LH1993_Wash = true, LH1993_Hunt = true,
}
local QUIET, STEP, BATCH, FEW = 20000, 250, 24, 30 -- ms sin escenas, ms entre tandas, imagenes por tanda, minimo que vale la pena

local stores, used, asleep = {}, {}, {}

-- Donde cada archivo del original se guarda las imagenes que ya pidio.
function LXLH.pictures()
    local store = {}
    stores[#stores + 1] = store
    return store
end

function LXLH.texture(name)
    local picture = getTexture(name)
    local folder = string.match(name, "^media/textures/(LH1993_%a+)/")
    if picture and folder and BIG[folder] and not string.find(name, "/fire/", 1, true) then -- el fuego se dibuja tambien fuera de las escenas
        used[folder] = (used[folder] or 0) + 1
        if asleep[folder] and lxlh_wake then lxlh_wake(picture) end
    end
    return picture
end

local quietAt, stepAt, forgot = nil, 0, false

local function rest()
    if not lxlh_isLoaded or not lxlh_isLoaded() then return end
    if LXLH.inScene() then
        quietAt, forgot = nil, false
        return
    end
    quietAt = quietAt or now
    if now - quietAt < QUIET or now - stepAt < STEP and now >= stepAt then return end
    stepAt = now
    for folder, n in pairs(used) do
        if n >= FEW then
            if not forgot then -- primero se olvidan todas: la que haga falta se vuelve a pedir
                forgot = true
                for _, store in ipairs(stores) do for key in pairs(store) do store[key] = nil end end
            end
            asleep[folder] = true
            if lxlh_sleep(folder, BATCH) < BATCH then used[folder] = nil end
            return
        end
    end
end
LXLH.tick("LXLH_Pictures", rest)
