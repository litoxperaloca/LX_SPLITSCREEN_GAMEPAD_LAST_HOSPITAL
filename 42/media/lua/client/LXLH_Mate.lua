--[[
    LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL - los que acompanian al jugador 1, fuera de las escenas.

    La historia cuida a su protagonista: no lo deja morir antes de tiempo, le quita el hambre, le baja el cansancio. Aca se
    hace lo mismo con los demas, y no se quedan atras: si caen vuelven en si junto al jugador 1, y donde la historia no
    deja salir a uno no deja salir a ninguno.
]]

require "LXLH_Core"
require "LXLH_Rhythm"
require "LXLH_Scene"
require "LXLH_Pads"

local EDGE = 16          -- la salud a la que cae, igual que para el jugador 1
local FAR, LOST = 18, 34 -- casillas: ofrecerle volver; en la huida, traerlo solo
local DOWN = 1200        -- ms de pantalla negra antes de levantarse
local SLOW = 500

local seen = {}   -- [numero] = el personaje que ya estaba en la historia
local falls = {}  -- [numero] = { at, back }
local notes = {}  -- [numero] = { text, till }

function LXLH.tell(num, key, ms)
    notes[num] = { text = getText(key), till = getTimestampMs() + (ms or 4000) }
end

-- Lejos del jugador 1, o en otro piso.
function LXLH.apartFromHero(p)
    local hero = LXLH.main()
    if not hero or hero:isDead() then return false end
    return math.abs(hero:getZ() - p:getZ()) > 0.6 or LXLH.gap(hero, p:getX(), p:getY()) > FAR
end

-- =====================================================================
-- Caer y levantarse
-- =====================================================================

local function health(p)
    local v = 100
    pcall(function() v = p:getBodyDamage():getOverallBodyHealth() end)
    pcall(function() v = math.min(v, p:getHealth() * 100) end)
    return v
end

function LXLH.fall(p)
    local num = p:getPlayerNum()
    if falls[num] then return end
    falls[num] = { at = getTimestampMs() }
    if LH1993_AGAIN then LH1993_AGAIN.heal(p) end
    LXLH.shield(p, DOWN * 3)
    pcall(function() p:setBlockMovement(true) end)
    if LH1993_Stage then LH1993_Stage.amb:play("Heart2") end
end

local function getUp(num, p, now)
    local q = falls[num]
    if not q.back and (now - q.at >= DOWN or now < q.at) then
        q.back = now
        LXLH.bring(p)
        if LH1993_AGAIN then LH1993_AGAIN.heal(p) end
        LXLH.tell(num, "UI_LXLH_up", 5000)
    elseif q.back and (now - q.back > 1500 or now < q.back) then
        falls[num] = nil
    end
end

-- =====================================================================
-- Lo que la historia le hace al protagonista
-- =====================================================================

local function running(md) return md.run ~= nil and md.run.st ~= "cabin" or md.storm ~= nil end

local function care(p, num, md)
    local free = md.boom ~= nil and md.boom.st == "free"
    if LH1993_MorgueKit then LH1993_MorgueKit.healthy(p, false) end -- las mordidas de la historia no contagian
    if not free then
        pcall(function()
            local b = p:getBodyDamage()
            if b:getOverallBodyHealth() < 45 then b:AddGeneralHealth(25) end
        end)
    end
    if not md.clockFree and LH1993_Clock then LH1993_Clock.needs(p) end -- el reloj esta quieto: nadie tiene hambre
    local work = LH1993_WORK
    if work and work.on() and work.street(p, LH1993_Guide.goal()) then
        LXLH.bring(p)
        LXLH.tell(num, "UI_LXLH_inside")
    elseif running(md) and LXLH.apartFromHero(p)
        and (math.abs(LXLH.main():getZ() - p:getZ()) > 0.6 or LXLH.gap(LXLH.main(), p:getX(), p:getY()) > LOST) then
        LXLH.bring(p)
    end
end

-- El fuego de la madrugada quema igual que al jugador 1.
local burntAt = {}

function LXLH.burn(p, num, now)
    if burntAt[num] and now - burntAt[num] < 1000 and now >= burntAt[num] then return end
    burntAt[num] = now
    LH1993_Stage.sound("PainM")
    pcall(function() p:getBodyDamage():ReduceGeneralHealth(4) end)
end

local slowAt = 0

LXLH.tick("LXLH_Mate", function()
    local mates = LXLH.mates()
    if #mates == 0 or LXLH.inScene() or not LXLH.on() then return end
    local now, md = getTimestampMs(), LXLH.story()
    local slow = now - slowAt >= SLOW or now < slowAt
    if slow then slowAt = now end
    for _, p in ipairs(mates) do
        local num = p:getPlayerNum()
        if seen[num] ~= p then
            seen[num] = p
            if LXLH.apartFromHero(p) then LXLH.bring(p) end
            LXLH.tell(num, "UI_LXLH_hello", 9000)
        end
        if falls[num] then
            getUp(num, p, now)
        else
            pcall(function() if p:isDeathDragDown() then p:setDeathDragDown(false) end end)
            if health(p) < EDGE then LXLH.fall(p) elseif slow then care(p, num, md) end
        end
    end
end)

-- =====================================================================
-- Lo que se ve en su mitad
-- =====================================================================

local function box(ui, text, y, r, g, b)
    local font = UIFont.Small
    local w, tw = LXLH.w(), getTextManager():MeasureStringX(font, text) + 24
    local x = math.max(4, (w - tw) / 2)
    ui:drawRect(x, y, tw, 24, 0.76, 0.04, 0.06, 0.07)
    ui:drawRect(x, y, tw, 2, 1, r, g, b)
    ui:drawTextCentre(text, w / 2, y + 5, 1, 0.94, 0.86, 1, font)
end

local function draw(ui)
    local num = LXLH.num()
    local p, now, h = LXLH.hero(), getTimestampMs(), LXLH.h()
    local q = falls[num]
    if q then
        local a = q.back and 1 - (now - q.back) / 1500 or (now - q.at) / DOWN
        ui:drawRect(0, 0, LXLH.w(), h, math.max(0, math.min(1, a)), 0, 0, 0)
    end
    local note = notes[num]
    if note then
        if now > note.till then notes[num] = nil else box(ui, note.text, h * 0.24, 1, 0.82, 0.4) end
    end
    if num == 0 or q or not p or not LXLH.hasPad(num) then return end
    local G = LH1993_Guide
    local goal = G and G.goal()
    local cabin = LH1993_SHAFT
    if goal and goal.action and G.near(p) or cabin and cabin.floorAt(LXLH.main()) and cabin.floorAt(p) then return end -- el cartel del original ya lo dice (LXLH.offer)
    if LXLH.goalAt(p) then
        local ok, why = LXLH.canCall(p)
        box(ui, getText(ok and "UI_LXLH_call" or why), h * 0.70, 0.35, 1, 0.72)
    elseif LXLH.on() and LXLH.apartFromHero(p) then
        box(ui, getText("UI_LXLH_back"), h * 0.78, 0.30, 0.55, 0.80)
    end
end

local Screen = ISUIElement:derive("LXLH_MateScreen")
function Screen:onMouseDown() return false end
function Screen:onMouseUp() return false end
function Screen:render()
    if getNumActivePlayers() < 2 or LXLH.inScene() then return end
    LXLH.each(self, draw)
end

local screen = nil
LXLH.tick("LXLH_MateScreen", function()
    if screen or getNumActivePlayers() < 2 then return end
    screen = Screen:new(0, 0, 1, 1)
    screen:initialise()
    screen:addToUIManager()
    screen.lhScene = true
    screen:backMost()
end)
