--[[
    LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL - nucleo (global LXLH)

    Los archivos LH1993_*.lua de este mod leen el ORIGINAL de Last Hospital instalado, le aplican reemplazos literales
    verificados y lo ejecutan en memoria (LXLH_Patch). Nada del autor se redistribuye ni se pisa en disco.

    La historia es para una persona y pregunta quien es con getPlayer(). En pantalla partida el juego responde con el
    ultimo jugador que toco, asi que aca esa pregunta es LXLH.hero():
      - siempre el jugador 1, el protagonista;
      - salvo dentro de LXLH.as(num, ...), donde es ese jugador: sus avisos, el soldado que lo mira a el, sus tiros.
]]

LXLH = LXLH or {}
LXLH.lite = true -- el modo liviano (LXLH_Lite): lo cambia LXLH_Options
LXLH.fewer = true -- menos zombis y soldados: tambien
LXLH.whole = true -- las escenas a pantalla completa, con el mundo dibujado una sola vez: tambien

require("LXLH_Patch").install(LXLH, require("LXLH_Target"), "LoadPatched")

-- =====================================================================
-- Quien es quien
-- =====================================================================

local MOST = 3 -- numeros de jugador: 0 a 3

local function human(num)
    local p = getSpecificPlayer(num)
    if p and not p:isNpc() then return p end
    return nil
end

-- Quien juega se pregunta cientos de veces por cuadro: se busca una vez (LXLH.beat) y cuando entra alguien.
local first, mates, people = nil, nil, 1

function LXLH.look() first, mates, people = nil, nil, getNumActivePlayers() end
Events.OnCreatePlayer.Add(LXLH.look)

function LXLH.main()
    first = first or getSpecificPlayer(0)
    return first
end

local actor = nil -- numero del jugador que "es" el protagonista por un momento

function LXLH.hero() return actor and human(actor) or LXLH.main() end

-- Numero de quien se trata ahora: el de LXLH.as, o el jugador 1.
function LXLH.num() return actor or 0 end

-- Algo corre en nombre de alguien que no es el jugador 1.
function LXLH.isOther() return actor ~= nil and actor ~= 0 end

-- Corre algo del original como si el protagonista fuera ese jugador.
function LXLH.as(num, fn, ...)
    local before = actor
    actor = num
    local ok, a, b, c = pcall(fn, ...)
    actor = before
    if not ok then error(a, 0) end
    return a, b, c
end

-- Los que acompanian al jugador 1 y estan vivos.
function LXLH.mates()
    if mates then return mates end
    local list = {}
    if people > 1 then
        for num = 1, MOST do
            local p = human(num)
            if p and not p:isDead() then list[#list + 1] = p end
        end
    end
    mates = list
    return list
end

-- Hay alguien mas que el jugador 1.
function LXLH.two() return people > 1 and #LXLH.mates() > 0 end

function LXLH.everyone()
    local list, p = {}, LXLH.main()
    if p and not p:isDead() then list[1] = p end
    for _, q in ipairs(LXLH.mates()) do list[#list + 1] = q end
    return list
end

function LXLH.eachMate(fn)
    for _, p in ipairs(LXLH.mates()) do
        local num = p:getPlayerNum()
        LXLH.as(num, fn, p, num)
    end
end

function LXLH.isLocalPerson(chr)
    return chr ~= nil and instanceof(chr, "IsoPlayer") and not chr:isNpc() and human(chr:getPlayerNum()) == chr
end

local function level(p) return math.floor(p:getZ() + 0.01) end
LXLH.level = level

function LXLH.gap(p, x, y) return math.sqrt((p:getX() - x) ^ 2 + (p:getY() - y) ^ 2) end

-- Lo que un sistema del original recuerda de cada acompaniante: el tiene una sola variable, la del protagonista.
local memories = {}

function LXLH.memory(name, num)
    local key = name .. num
    memories[key] = memories[key] or {}
    return memories[key]
end

-- =====================================================================
-- La historia
-- =====================================================================

function LXLH.scene() return LH1993_Stage ~= nil and LH1993_Stage.now ~= nil end

-- Una escena, o una de las dos presentaciones del comienzo.
function LXLH.inScene()
    return LXLH.scene() or LH1993_INTRO ~= nil or LH1993_CONVOY_UI ~= nil
end

function LXLH.story()
    local md = ModData.getOrCreate("LH1993_Story")
    return md
end

-- La historia esta en marcha: ya paso la primera escena y todavia no termino.
function LXLH.on()
    local md = LXLH.story()
    return md.hallDone == true and not md.over
end

-- =====================================================================
-- Dibujar en la mitad de cada uno
-- =====================================================================

local drawing, left, top = nil, 0, 0 -- numero del jugador cuya mitad se dibuja ahora, y donde empieza

function LXLH.drawing() return drawing end

function LXLH.w() return drawing and getPlayerScreenWidth(drawing) or getCore():getScreenWidth() end
function LXLH.h() return drawing and getPlayerScreenHeight(drawing) or getCore():getScreenHeight() end

-- Un lugar del mundo en la pantalla del jugador del que se trata; dentro de su mitad, contado desde su borde.
function LXLH.sx(x, y, z) return isoToScreenX(drawing or actor or 0, x, y, z) - left end
function LXLH.sy(x, y, z) return isoToScreenY(drawing or actor or 0, x, y, z) - top end
function LXLH.zoom() return getCore():getZoom(drawing or actor or 0) end

-- Lo que mide el mundo del jugador 1, se este dibujando o no.
function LXLH.half() return getPlayerScreenWidth(actor or 0) end

-- Ancho de una ventana de avisos: las cuentas del original son para una pantalla entera.
function LXLH.wide(most, share, w)
    if not drawing then return math.min(most, w * share) end
    return math.min(most, w - 40)
end

local told = false

-- El recorte para no pasarse a la otra mitad corta el dibujo en pedazos para la placa, y casi todos los avisos, en casi todos
-- los cuadros, no tienen nada que mostrar: se pone recien con el primer trazo.
local waiting = nil -- el aviso que todavia no dibujo nada
local STROKES = { "drawRect", "drawRectBorder", "drawTextureScaled", "drawText", "drawTextCentre", "drawTextRight", "drawTextZoomed",
    "drawLine2", "drawTextureAllPoint", "drawTexture", "drawRectStatic", "drawTextureScaledAspect" }

-- Las tareas van arriba a la izquierda, siempre en la misma columna. En media pantalla los avisos del medio no entran al lado:
-- van debajo.
local PANEL = 84
local panels = {} -- [numero] = { bottom, at }

function LXLH.panelAt(bottom)
    local now, q = getTimestampMs(), panels[drawing]
    if q and q.at == now then bottom = math.max(bottom, q.bottom) end
    panels[drawing] = { bottom = bottom, at = now }
end

-- Desde donde se apilan los avisos del medio.
function LXLH.top(h)
    local q = drawing and panels[drawing]
    if not q or getTimestampMs() - q.at > 300 then return math.floor(h * 0.012) end
    return math.min(q.bottom + 6, math.floor(h * 0.32)) -- la lista del final elegido es alta
end

-- La ventana de un logro: en media pantalla, debajo de los demas avisos.
function LXLH.medalTop(y, height, h, now)
    if not drawing then return y end
    return LH1993_Stage.slot(4, height, h, now)
end

local function clip(ui)
    if not ui.lxStrokes then
        ui.lxStrokes = true
        for _, name in ipairs(STROKES) do
            local stroke = ui[name]
            if name == "drawRect" then
                ui[name] = function(self, x, y, w, h, ...)
                    if waiting == self then
                        waiting = nil
                        self:setStencilRect(0, 0, LXLH.w(), LXLH.h())
                    end
                    if drawing and x == PANEL and w > 3 then LXLH.panelAt(y + h) end
                    return stroke(self, x, y, w, h, ...)
                end
            elseif stroke then
                ui[name] = function(self, ...)
                    if waiting == self then
                        waiting = nil
                        self:setStencilRect(0, 0, LXLH.w(), LXLH.h())
                    end
                    return stroke(self, ...)
                end
            end
        end
    end
    waiting = ui
end

-- Dibuja los avisos del original una vez por jugador, cada vez en su mitad y con el como protagonista.
function LXLH.each(ui, draw)
    if getNumActivePlayers() < 2 or LXLH.inScene() then return draw(ui) end
    local pad = LH1993_Pad
    local padOn = pad and pad.on
    for num = 0, MOST do
        local p = human(num)
        if p and (num == 0 or not p:isDead()) then
            drawing, left, top = num, getPlayerScreenLeft(num), getPlayerScreenTop(num)
            ui:setX(left)
            ui:setY(top)
            if pad and num > 0 then pad.on = true end
            clip(ui)
            local ok, err = pcall(LXLH.as, num, draw, ui)
            if waiting == ui then waiting = nil else ui:clearStencilRect() end
            if pad then pad.on = padOn end
            if not ok and not told then
                told = true
                LXLH.log("aviso del jugador " .. (num + 1) .. ": " .. tostring(err))
            end
        end
    end
    drawing, left, top = nil, 0, 0
    ui:setX(0)
    ui:setY(0)
end

-- Lo que se dibuja sobre el mundo en una escena: las dos camaras miran lo mismo, asi que se dibuja en las dos mitades.
local AT = { -- que argumentos son x, y de cada funcion de dibujo
    drawRect = { { 1, 2 } }, drawRectBorder = { { 1, 2 } }, drawTextureScaled = { { 2, 3 } }, drawText = { { 2, 3 } },
    drawTextCentre = { { 2, 3 } }, drawLine2 = { { 1, 2 }, { 3, 4 } }, drawTextureAllPoint = { { 2, 3 }, { 4, 5 }, { 6, 7 }, { 8, 9 } },
}

-- Este cuadro tiene una sola vista, la del jugador 1, a pantalla completa (OneView.java).
function LXLH.oneView() return lxlh_isOneView ~= nil and lxlh_isOneView() end

function LXLH.twice(ui, fn, ...)
    if getNumActivePlayers() < 2 or not ui.setStencilRect or LXLH.oneView() then return fn(...) end
    local calls = {}
    local own = {}
    for name in pairs(AT) do
        own[name] = rawget(ui, name)
        ui[name] = function(_, ...) calls[#calls + 1] = { name, { ... }, select("#", ...) } end
    end
    local ok, a, b = pcall(fn, ...)
    for name in pairs(AT) do ui[name] = own[name] end
    for num = 0, MOST do
        if human(num) then
            local dx, dy = getPlayerScreenLeft(num), getPlayerScreenTop(num)
            ui:setStencilRect(dx, dy, getPlayerScreenWidth(num), getPlayerScreenHeight(num))
            for _, call in ipairs(calls) do
                local args = {}
                for i = 1, call[3] do args[i] = call[2][i] end
                for _, at in ipairs(AT[call[1]]) do args[at[1]], args[at[2]] = args[at[1]] + dx, args[at[2]] + dy end
                pcall(ui[call[1]], ui, unpack(args, 1, call[3]))
            end
            ui:clearStencilRect()
        end
    end
    if not ok then error(a, 0) end
    return a, b
end

-- =====================================================================
-- Lo que se ve en la mitad de cada uno: luces de las cosas y transparencia de la gente
-- =====================================================================

local function views(fn)
    for num = 0, math.max(1, people) - 1 do fn(num) end
end

function LXLH.highlight(o, color, on)
    if on then -- un objeto de una zona que ya se descargo hace fallar el dibujo de ese cuadro
        local g = o:getSquare()
        if not g or not g:getChunk() then return end
    end
    views(function(num)
        if on and color then o:setHighlightColor(num, color) end
        o:setHighlighted(num, on, false)
    end)
end

function LXLH.outline(o, color, on)
    views(function(num)
        if on and color then o:setOutlineHighlightCol(num, color) end
        o:setOutlineHighlight(num, on)
    end)
end

function LXLH.tint(o, color) views(function(num) o:setHighlightColor(num, color) end) end

function LXLH.alpha(chr, a) views(function(num) chr:setAlphaAndTarget(num, a) end) end

-- =====================================================================
-- A quien persiguen
-- =====================================================================

local picked = {} -- [sistema] = { num =, at = }
local HOLD, NEARER = 1500, 1.5

-- El jugador que le toca a un sistema de la historia (los soldados del patio, los de los pisos...).
-- score(p): cuanto mas chico, mas expuesto; nil si ese jugador no cuenta. Sin nadie, el jugador 1.
function LXLH.prey(name, score)
    local mates = LXLH.mates()
    if #mates == 0 then return LXLH.main() end
    local now, was = getTimestampMs(), picked[name]
    local best, low, held
    for _, p in ipairs(LXLH.everyone()) do
        local v = score(p)
        if v then
            if was and was.num == p:getPlayerNum() then held = v end
            if not low or v < low then best, low = p, v end
        end
    end
    if not best then
        picked[name] = nil
        return LXLH.main()
    end
    if held and best:getPlayerNum() ~= was.num and (now - was.at < HOLD and now >= was.at or held - low < NEARER) then
        return human(was.num)
    end
    if not was or was.num ~= best:getPlayerNum() then picked[name] = { num = best:getPlayerNum(), at = now } end
    return best
end

-- El que le tocaba la ultima vez, sin volver a elegir.
function LXLH.preyNow(name)
    local was = picked[name]
    local p = was and human(was.num)
    return p and not p:isDead() and p or LXLH.main()
end

-- Distancia al jugador mas cercano: p, o cualquiera que este en ese piso.
function LXLH.apart(p, x, y, z)
    local d = math.abs(x - p:getX()) + math.abs(y - p:getY())
    for _, q in ipairs(LXLH.everyone()) do
        if q ~= p and math.abs(q:getZ() - z) < 0.6 then d = math.min(d, math.abs(x - q:getX()) + math.abs(y - q:getY())) end
    end
    return d
end

-- Ese lugar lo ve el jugador del que se trata; fuera de LXLH.as, cualquiera de los dos.
function LXLH.sees(square)
    if actor then return square:isCanSee(actor) end
    for num = 0, math.max(1, getNumActivePlayers()) - 1 do
        if human(num) and square:isCanSee(num) then return true end
    end
    return false
end

-- Lo que lleva cualquiera de los dos sirve para la historia; el original solo mira la mochila del protagonista.
function LXLH.find(p, itemType)
    local it = p:getInventory():getItemFromTypeRecurse(itemType)
    if it or p ~= LXLH.main() then return it end
    for _, q in ipairs(LXLH.mates()) do
        it = q:getInventory():getItemFromTypeRecurse(itemType)
        if it then return it end
    end
    return nil
end

-- =====================================================================
-- Botones que no son el objetivo: la puerta de la morgue
-- =====================================================================

local prompts = {}

-- fn(p): ese jugador esta donde el boton X hace algo.
function LXLH.prompt(fn) prompts[#prompts + 1] = fn end

function LXLH.prompted(p)
    for _, fn in ipairs(prompts) do
        local ok, yes = pcall(fn, p)
        if ok and yes then return true end
    end
    return false
end

-- "[E] " con teclado y "(X) " con mando: el nombre de un boton ya trae sus parentesis.
function LXLH.key(name)
    if string.sub(name, 1, 1) == "(" then return name .. " " end
    return "[" .. name .. "] "
end

-- El cartel de un objetivo. Al que acompania le dice quien lo hace, o por que no puede pedirlo ahora. short: entra poco texto.
function LXLH.offer(action, name, p, short)
    if not LXLH.isOther() or not LXLH.hasPad(LXLH.num()) then return LXLH.key(name) .. action end
    local ok, why = LXLH.canCall(p)
    if ok then return LXLH.key(name) .. action .. " - " .. getText("UI_LXLH_does") end
    return short and getText(why) or action .. " - " .. getText(why)
end

-- Las opciones del menu contextual mandan al jugador 1; a los demas les alcanza con el boton X.
function LXLH.onMenu(fn)
    Events.OnFillWorldObjectContextMenu.Add(function(num, context, objects, test)
        if num > 0 then return end
        return fn(num, context, objects, test)
    end)
end

-- =====================================================================
-- Los mods que no descansan durante la historia
-- =====================================================================

-- El original duerme las tareas de los demas mods mientras cuenta la historia. Los LX que arreglan la pantalla partida, los
-- mandos o el rendimiento tienen que seguir; los que traen gente o necesidades (Amy, Bandits, taxi, Lifestyle) descansan
-- como dice el autor. Por el nombre de sus archivos: LXSplitAim_Main.lua, LXCF_Options.lua...
local AWAKE = {
    lxsplitaim = true, lxsa = true, lxcf = true, lxperf = true, lxlf = true, lxsi = true, lxwp = true, lx = true,
    lxgw = true, lxrb = true, lxhp = true, lxjr = true, lxlh = true,
}

function LXLH.isHelper(path)
    local file = path and string.match(path, "([^/]+)$")
    if not file then return false end
    return AWAKE[string.match(file, "^(lx%w*)_") or ""] == true or file == "coopmeleeoutline.lua"
end

-- El original decide a quien duerme con LH1993_GUARD.alien. Nuestros propios archivos tambien le parecen ajenos: el juego
-- le pone a lo que carga LXLH_Patch el nombre de ese archivo.
function LXLH.wakeHelpers()
    local guard = LH1993_GUARD
    if not guard or guard.lxAlien then return end
    guard.lxAlien = guard.alien
    guard.alien = function(fn)
        if type(fn) == "function" and LXLH.isHelper(guard.path(fn)) then return false end
        return guard.lxAlien(fn)
    end
end
