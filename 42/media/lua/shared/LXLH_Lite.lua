--[[
    LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL - el modo liviano (encendido de fabrica: LXLH.lite).

    El juego guarda cada pedazo de mapa ya dibujado y lo rehace en la placa de video cuando cambia algo: una luz, un piso, un
    objeto. El original cambia cosas todo el tiempo. Aca, sin sacarle nada a la historia:
      - ninguna luz se mueve ni parpadea, y la claridad general no sube y baja;
      - el camino al objetivo se dibuja en la pantalla y no en el piso;
      - mientras una escena tapa toda la pantalla, el mundo de atras no se dibuja;
      - las imagenes de las escenas entran mas chicas a la placa (Java: Shrink);
      - el agua avanza de a tandas y se dibujan menos llamas.
]]

require "LXLH_Core"

function LXLH.many(rich, lite) return LXLH.lite and lite or rich end

-- Algo que corre en cada cuadro y no hace falta: en el modo liviano, una vez cada tantos ms.
local turns = {}
function LXLH.turn(name, ms)
    if not LXLH.lite then return true end
    local now = getTimestampMs()
    local last = turns[name]
    if last and now - last < ms and now >= last then return false end
    turns[name] = now
    return true
end

-- Lo que el mapa dice de una casilla no cambia: se pregunta una vez. fn puede responder nil.
local known, many = {}, 0
function LXLH.remember(what, x, y, z, fn)
    local key = what .. x .. "," .. y .. "," .. z
    local v = known[key]
    if v == nil then
        if many > 5000 then known, many = {}, 0 end
        v = fn(x, y, z) or false
        known[key], many = v, many + 1
    end
    return v or nil
end

-- =====================================================================
-- Cuantos son
-- =====================================================================

-- Con LXLH.fewer vale el ajuste "menos" del original (la mitad); en los pisos, un tercio: 23, 22, 37 y 20 en vez de 70, 66, 112 y 62.
function LXLH.share() return LXLH.fewer and 0.335 or 0.5 end

-- Los de un piso, de a tres cada decima de segundo. Devuelve cuantos van a ser.
local queue, queueAt = {}, 0
function LXLH.gradually(floor, n, fn)
    if not LXLH.lite then return fn(n) end
    queue[#queue + 1] = { floor = floor, left = n, fn = fn }
    return n
end

-- Los que todavia faltan en ese piso: el original los daria por perdidos y los pondria de nuevo.
function LXLH.coming(floor)
    local n = 0
    for _, q in ipairs(queue) do if q.floor == floor then n = n + q.left end end
    return n
end

function LXLH.arrive(now, story)
    local q = queue[1]
    if not q or now - queueAt < 100 and now >= queueAt then return end
    queueAt = now
    if not story.boom or story.boom.st ~= "free" or story.over or story.run or story.storm then queue = {} return end
    local k = math.min(3, q.left)
    q.left = q.left - k
    if q.left <= 0 then table.remove(queue, 1) end
    pcall(q.fn, k)
end

-- =====================================================================
-- Cada casilla que se carga
-- =====================================================================

-- Son miles por segundo al caminar, y el original pone siete funciones a mirar cada una. Aca una sola, que descarta las de afuera.
local AREA = { 1340, 4765, 1505, 4905 } -- el hospital y sus patios: lo mas grande que mira alguna
local squares, spots = {}, {}
local told = false

local function loaded(s)
    local x, y = s:getX(), s:getY()
    if x < AREA[1] or x > AREA[3] or y < AREA[2] or y > AREA[4] then
        local fn = spots[x] and spots[x][y]
        if fn then fn(s) end
        return
    end
    for _, fn in ipairs(squares) do
        local ok, err = pcall(fn, s)
        if not ok and not told then
            told = true
            LXLH.log("una casilla: " .. tostring(err))
        end
    end
end

local listening = false
local function listen()
    if listening then return end
    listening = true
    Events.LoadGridsquare.Add(loaded)
end
function LXLH.onSquare(fn) squares[#squares + 1] = fn listen() end
function LXLH.onSquareAt(x, y, fn) spots[x] = spots[x] or {} spots[x][y] = fn listen() end

-- =====================================================================
-- Las luces
-- =====================================================================

-- Las que van con alguien, las de los disparos y las del fuego que avanza: cada paso seria una luz nueva.
local RESTLESS = { "^army%d", "^way_", "^fm%d", "^hfire", "^fire%d" }

function LXLH.steady(key)
    if not LXLH.lite then return true end
    for _, pattern in ipairs(RESTLESS) do if string.find(key, pattern) then return false end end
    return true
end

-- La noche: pareja, adentro y afuera, y alcanza para ver sin los reflectores.
LXLH.NIGHT_LIGHT, LXLH.FILM_LIGHT = 0.28, 0.30

-- La hora con la que se pinta el cielo mientras la historia tiene el reloj quieto. El original lo deja correr unos segundos y
-- lo vuelve atras, una y otra vez: al amanecer, la claridad iba y venia.
function LXLH.skyHour(md)
    if md.evening then return md.clock end
    if LXLH.lite and md.clock and md.clock < 7 then return 5.6 end
    return nil
end

-- El agua que sube cambia pisos: una tanda cada tanto.
local waterAt = 0
function LXLH.waterTurn(now)
    if not LXLH.lite then return true end
    if now - waterAt < 3000 and now >= waterAt then return false end
    waterAt = now
    return true
end

-- =====================================================================
-- El camino al objetivo, en la pantalla
-- =====================================================================

-- La busqueda avanza desde el objetivo por orden de distancia: ya paso por esa casilla, y con margen.
function LXLH.reached(wave, key)
    local cost = wave.cost[key]
    return LXLH.lite and cost ~= nil and wave.c > cost + 20
end

-- shown es la lista de LH1993_Guide. Ahi una casilla son varios pedazos de piso; aca, un solo punto.
function LXLH.dot(shown, x, y, key, pos, piece, last)
    if piece and piece >= 8 then return end -- las esquinas de una diagonal: casillas de al lado
    local e = shown[key]
    if not e or e.o then
        e = { x = x, y = y }
        shown[key] = e
    end
    e.on, e.pos, e.last = true, pos, last or e.last
end

-- shut: las puertas cerradas del camino. z: el piso del objetivo.
function LXLH.drawWay(ui, w, h, shown, shut, z)
    local p = LXLH.hero()
    if not p or LXLH.level(p) ~= z or LXLH.inScene() then return end
    local zoom = math.max(0.5, LXLH.zoom())
    local a, b = math.max(6, 10 / zoom), math.max(4, 6 / zoom)
    for _, e in pairs(shown) do
        if not e.o then
            local x, y = LXLH.sx(e.x + 0.5, e.y + 0.5, z), LXLH.sy(e.x + 0.5, e.y + 0.5, z)
            if x > 0 and y > 0 and x < w and y < h then
                if e.last then
                    ui:drawRect(x - a * 1.5, y - b * 1.5, a * 3, b * 3, 0.75, 1, 0.70, 0.28)
                else
                    ui:drawRect(x - a / 2, y - b / 2, a, b, 0.70, 0.35, 1.0, 0.72)
                end
            end
        end
    end
    for _, o in ipairs(shut) do
        local g = o:getSquare()
        if g then
            local x, y = LXLH.sx(g:getX() + 0.5, g:getY() + 0.5, z + 0.35), LXLH.sy(g:getX() + 0.5, g:getY() + 0.5, z + 0.35)
            if x > 0 and y > 0 and x < w and y < h then ui:drawRectBorder(x - a, y - a * 1.6, a * 2, a * 3.2, 0.85, 0.35, 1.0, 0.72) end
        end
    end
end

-- =====================================================================
-- Una escena que tapa todo: el mundo de atras no se dibuja
-- =====================================================================

local covered, hidden = false, false

-- Las escenas empiezan cada cuadro con un rectangulo opaco del tamanio de la pantalla. Si hubo uno, lo de abajo no se ve.
function LXLH.watchCover(ui)
    if rawget(ui, "lxCover") then return end
    ui.lxCover = true
    local rect = ui.drawRect
    ui.drawRect = function(self, x, y, w, h, a, r, g, b)
        if a and a >= 0.995 and x <= 0 and y <= 0 and w >= getCore():getScreenWidth() and h >= getCore():getScreenHeight() then covered = true end
        return rect(self, x, y, w, h, a, r, g, b)
    end
end

local function world(on)
    if hidden == not on then return end
    hidden = not on
    pcall(function() getWorld():setDrawWorld(on) end)
end
function LXLH.worldHidden() return hidden end

Events.OnPreUIDraw.Add(function() covered = false end)
Events.OnPostUIDraw.Add(function() world(not (covered and LXLH.lite and LXLH.inScene())) end)
-- Por si la interfaz deja de dibujarse en medio de una escena.
Events.OnTick.Add(function() if hidden and not LXLH.inScene() then world(true) end end)
Events.OnGameStart.Add(function() hidden = true world(true) end)

-- =====================================================================
-- El medidor: una linea por minuto en console.txt mientras dura la historia
-- =====================================================================

local EVERY = 60000
local m = nil

function LXLH.measure(now, story)
    if not story.introSeen and not LXLH.inScene() or story.over then m = nil return end
    if not m or now < m.last or now - m.last > 5000 then m = { from = now, last = now, n = 0, slow = 0, worst = 0, light = 0, scene = 0 } return end
    local ms = now - m.last
    m.last, m.n, m.worst = now, m.n + 1, math.max(m.worst, ms)
    if ms > 60 then m.slow = m.slow + 1 end
    if lxlh_lightJobs and lxlh_lightJobs() > 0 then m.light = m.light + 1 end
    if LXLH.inScene() then m.scene = m.scene + 1 end
    if now - m.from < EVERY then return end
    local p = LXLH.main()
    LXLH.log(string.format("medidor: %.1f cuadros por segundo, el peor de %d ms, %d de mas de 60 ms, luz recalculada en %d%%, escenas %d%%, jugadores %d, modo liviano %s, en %d,%d,%d",
        m.n * 1000 / (now - m.from), m.worst, m.slow, 100 * m.light / m.n, 100 * m.scene / m.n, getNumActivePlayers(), LXLH.lite and "si" or "no",
        p and p:getX() or 0, p and p:getY() or 0, p and p:getZ() or 0))
    m = nil
end
