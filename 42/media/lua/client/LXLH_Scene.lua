--[[
    LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL - las escenas, de a dos.

    La camara del juego sigue siempre a su jugador. Mientras dura una escena los acompaniantes van, sin verse, en el lugar
    exacto del jugador 1: las dos mitades muestran lo mismo y los dos miran la escena. Quedan tan protegidos como el.
    Al terminar cada uno vuelve a donde estaba; si la escena llevo al jugador 1 a otro lado, aparecen junto a el.
]]

require "LXLH_Core"
require "LXLH_Rhythm"

local NEAR = 12       -- casillas: mas que eso, la escena se lo llevo a otro lado
local GRACE = 2500    -- ms sin que nadie lo toque al volver
local ZOOM_MS = 90

local cast = nil      -- los que miran la escena: [numero] = { x, y, z, zoom, auto }
local from = nil      -- donde estaba el jugador 1 cuando empezo
local pending = false -- la escena termino: en el proximo cuadro vuelven, si no empezo otra
local shielded = {}   -- [numero] = hasta cuando esta protegido
local zoomed = {}     -- [numero] = { zoom, auto, at, n }: camaras que vuelven a donde estaban

local function guard(p, on)
    pcall(function() p:setBlockMovement(on) end)
    pcall(function() p:setGhostMode(on) end)
    pcall(function() p:setGodMod(on) end)
end

local function unseen(p, on)
    pcall(function() p:setSceneCulled(on) end)
    pcall(LXLH.alpha, p, on and 0.0 or 1.0)
    if not on then pcall(function() p:resetModelNextFrame() end) end
end

local function put(p, x, y, z)
    p:setX(x) p:setY(y) p:setZ(z)
    pcall(function() p:setLastX(x) p:setLastY(y) p:setLastZ(z) end)
    pcall(function()
        local g = getCell():getGridSquare(math.floor(x), math.floor(y), math.floor(z + 0.01))
        if g and p:getCurrentSquare() ~= g then p:setCurrent(g) end
    end)
end
LXLH.put = put

-- Un lugar libre al lado del jugador 1, del mismo lado de las paredes.
local function beside(hero, turn)
    local x, y, z = math.floor(hero:getX()), math.floor(hero:getY()), LXLH.level(hero)
    local cell = getCell()
    local here = cell:getGridSquare(x, y, z)
    for r = 1, 2 do
        for i = 0, 7 do
            local a = (i + turn * 2) * math.pi / 4
            local u, v = x + math.floor(math.cos(a) * r + 0.5), y + math.floor(math.sin(a) * r + 0.5)
            local g = cell:getGridSquare(u, v, z)
            if g and here and g:getFloor() and not g:isSolid() and not g:isSolidTrans() and g:isInARoom() == here:isInARoom() then
                local shut = false
                pcall(function() shut = r == 1 and here:isBlockedTo(g) end)
                if not shut then return u + 0.5, v + 0.5, z end
            end
        end
    end
    return hero:getX(), hero:getY(), hero:getZ()
end

function LXLH.shield(p, ms)
    guard(p, true)
    pcall(function() p:setBlockMovement(false) end)
    shielded[p:getPlayerNum()] = getTimestampMs() + ms
end

-- Lo trae al lado del jugador 1.
function LXLH.bring(p)
    local hero = LXLH.main()
    if not hero then return false end
    pcall(function() ISTimedActionQueue.clear(p) end)
    pcall(function() local v = p:getVehicle() if v then v:exit(p) end end)
    put(p, beside(hero, p:getPlayerNum()))
    LXLH.shield(p, GRACE)
    return true
end

-- =====================================================================
-- LX_SplitAim: en una escena el stick derecho es la mano, no la mira
-- =====================================================================

local aimWas = nil -- [numero] = como tenia cada uno la ayuda de punteria

local function aimOff()
    local M = LXSplitAim
    if not M or not M.enabled or aimWas then return end
    aimWas = {}
    for num = 0, 3 do
        aimWas[num] = M.enabled[num] == nil and "nada" or M.enabled[num]
        M.enabled[num] = false -- LXSplitAim suelta solo la mira en su proxima vuelta
    end
end

local function aimBack()
    local M = LXSplitAim
    if not M or not aimWas then return end
    for num = 0, 3 do
        if aimWas[num] == "nada" then M.enabled[num] = nil else M.enabled[num] = aimWas[num] end
    end
    aimWas = nil
end

-- El juego mueve la camara de a poco: lo que muestra ahora no dice adonde va. Adonde va se sabe por los pasos de al lado.
local function steps(num)
    local core = getCore()
    return { core:getNextZoom(num, 1), core:getNextZoom(num, -1) }
end

-- Un paso de rueda hacia ese lugar. true: ya esta.
local function zoomStep(num, want)
    local up, down = getCore():getNextZoom(num, 1), getCore():getNextZoom(num, -1)
    local du, dd = want[1] - up, want[2] - down
    if math.abs(du) < 0.001 and math.abs(dd) < 0.001 then return true end
    getCore():doZoomScroll(num, (du > 0.001 or dd > 0.001) and 1 or -1)
    return false
end

-- =====================================================================
-- Empieza, sigue y termina: lo llama LH1993_Stage
-- =====================================================================

function LXLH.sceneBegin()
    aimOff()
    pending = false
    local hero = LXLH.main()
    if not hero then return end
    if not from then from = { hero:getX(), hero:getY(), hero:getZ() } end
    cast = cast or {}
    for _, p in ipairs(LXLH.mates()) do
        local num = p:getPlayerNum()
        if not cast[num] then
            local q = { x = p:getX(), y = p:getY(), z = p:getZ() }
            if zoomed[num] then
                q.zoom, q.auto, zoomed[num] = zoomed[num].zoom, zoomed[num].auto, nil
            else
                pcall(function() q.zoom = steps(num) end)
                pcall(function() q.auto = getCore():getAutoZoom(num) end)
            end
            pcall(function() getCore():setAutoZoom(num, false) end)
            pcall(function() ISTimedActionQueue.clear(p) end)
            pcall(function() local v = p:getVehicle() if v then v:exit(p) end end)
            cast[num] = q
        end
        shielded[num] = nil
        guard(p, true)
        unseen(p, true)
    end
end

local zoomAt = 0

function LXLH.sceneStep()
    local hero = LXLH.main()
    if not cast or not hero then return end
    local now = getTimestampMs()
    local wheel = now - zoomAt >= ZOOM_MS or now < zoomAt
    if wheel then zoomAt = now end
    local x, y, z = hero:getX(), hero:getY(), hero:getZ()
    for num in pairs(cast) do
        local p = getSpecificPlayer(num)
        if p and not p:isDead() then
            if p:getX() ~= x or p:getY() ~= y or p:getZ() ~= z then put(p, x, y, z) end
            pcall(function() p:setForwardDirection(hero:getForwardDirection()) end) -- lo que ve depende de hacia donde mira
            pcall(LXLH.alpha, p, 0.0)
            if wheel then pcall(zoomStep, num, steps(0)) end
        end
    end
end

function LXLH.sceneEnd() pending = true end

local function back()
    pending = false
    aimBack()
    local hero, places, start = LXLH.main(), cast or {}, from
    cast, from = nil, nil
    local moved = hero and start and (LXLH.gap(hero, start[1], start[2]) > NEAR or math.abs(hero:getZ() - start[3]) > 0.5)
    for num, q in pairs(places) do
        local p = getSpecificPlayer(num)
        if p then
            guard(p, false)
            unseen(p, false)
            if not p:isDead() then
                if moved or not getCell():getGridSquare(math.floor(q.x), math.floor(q.y), math.floor(q.z + 0.01)) then
                    LXLH.bring(p)
                else
                    put(p, q.x, q.y, q.z)
                    LXLH.shield(p, GRACE)
                end
            end
            if q.zoom then zoomed[num] = { zoom = q.zoom, auto = q.auto, at = 0 } end
        end
    end
end

-- Uno que entra a jugar en medio de una escena la mira desde el cuadro siguiente.
local function late()
    if not cast then return end
    for _, p in ipairs(LXLH.mates()) do
        if not cast[p:getPlayerNum()] then LXLH.sceneBegin() return end
    end
end

LXLH.tick("LXLH_Scene", function()
    if LXLH.scene() then
        late()
        LXLH.sceneStep() -- antes de dibujar el mundo: las dos camaras parten del mismo lugar
        return
    end
    if pending then back() end
    local now = getTimestampMs()
    for num, till in pairs(shielded) do
        if now >= till or till > now + GRACE * 2 then
            shielded[num] = nil
            local p = getSpecificPlayer(num)
            if p then guard(p, false) end
        end
    end
    for num, q in pairs(zoomed) do
        if now - q.at >= ZOOM_MS then
            q.at = now
            q.n = (q.n or 0) + 1
            local ok, done = pcall(zoomStep, num, q.zoom)
            if not ok or done or q.n > 20 then
                zoomed[num] = nil
                if q.auto then pcall(function() getCore():setAutoZoom(num, true) end) end
            end
        end
    end
end)

function LXLH.isWatching(num) return cast ~= nil and cast[num] ~= nil end

-- Las dos mitades muestran lo mismo: el mundo se dibuja una vez, a pantalla completa. Se pide en cada cuadro, tambien en
-- pausa: si esto deja de correr, el juego vuelve solo a las dos mitades.
local asked = false
Events.OnTickEvenPaused.Add(function()
    local want = LXLH.whole and cast ~= nil and LXLH.two()
    if not lxlh_oneView or not want and not asked then return end
    asked = want
    lxlh_oneView(want)
end)

-- Una partida cerrada en medio de una escena guarda la proteccion puesta.
Events.OnCreatePlayer.Add(function(num, p)
    if num > 0 and p and not LXLH.scene() then guard(p, false) end
end)
