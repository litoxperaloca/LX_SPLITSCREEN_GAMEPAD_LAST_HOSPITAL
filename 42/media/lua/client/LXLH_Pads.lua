--[[
    LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL - los mandos.

    LH1993_Pad traduce UN mando a las teclas de la historia: el ultimo que toco un boton, sea de quien sea. Aca:
      - en una escena o en el menu de pausa valen los dos: los minijuegos y las charlas los juega cualquiera;
      - fuera de eso las teclas de la historia salen solo del mando del jugador 1;
      - los demas tienen X: en un objetivo, llama al jugador 1; mantenida, vuelve con el.
]]

require "LXLH_Core"

local function idOf(num)
    local j = getJoypadData and getJoypadData(num)
    return j and j.id and j.id ~= -1 and j.id or nil
end

function LXLH.hasPad(num) return idOf(num) ~= nil end

-- El mando que manda. shared: escena o menu, donde sirve cualquiera.
function LXLH.padOf(id, shared)
    if getNumActivePlayers() < 2 then return id end
    if not shared then return idOf(0) end
    if id and isJoypadConnected(id) then return id end
    for num = 0, 3 do
        local other = idOf(num)
        if other and isJoypadConnected(other) then return other end
    end
    return nil
end

-- Los mandos que se leen: todos los que tienen jugador, o solo ese.
local function reading(id, shared)
    local ids = { id }
    if not shared then return ids end
    for num = 0, 3 do
        local other = idOf(num)
        if other and other ~= id and isJoypadConnected(other) then ids[#ids + 1] = other end
    end
    return ids
end

local function farther(ids, axisX, axisY)
    local x, y, d = 0, 0, -1
    for _, id in ipairs(ids) do
        local u, v = axisX(id), axisY(id)
        if u * u + v * v > d then x, y, d = u, v, u * u + v * v end
    end
    return x, y
end

-- Los dos sticks: de cada uno, el que este mas inclinado.
function LXLH.sticks(id, shared)
    local ids = reading(id, shared)
    local lx, ly = farther(ids, getJoypadMovementAxisX, getJoypadMovementAxisY)
    local ax, ay = farther(ids, getJoypadAimingAxisX, getJoypadAimingAxisY)
    return lx, ly, ax, ay, ids
end

function LXLH.any(ids, pressed)
    for _, id in ipairs(ids) do if pressed(id) then return true end end
    return false
end

-- Un boton sigue apretado mientras alguno de los dos lo tenga.
local fingers = {}

function LXLH.hold(held, id, button, on)
    local who = fingers[button] or {}
    fingers[button] = who
    who[id] = on or nil
    held[button] = nil
    for _ in pairs(who) do held[button] = true end
end

function LXLH.letGo() fingers = {} end

-- Nuestro cuaderno cerro el menu de pausa por su cuenta: el mando de quien lo abrio vuelve al juego.
function LXLH.menuShut(screen)
    for num = 0, 3 do
        local j = getJoypadData and getJoypadData(num)
        if j and j.focus == screen then
            j.inMainMenu = false
            j.focus = nil
            JoypadState.restoreAllFocus()
        end
    end
end

-- =====================================================================
-- El boton X de los que acompanian
-- =====================================================================

local CALL = 14 -- casillas: a esa distancia el jugador 1 llega de un salto
local HOLD = 900

local function goalAt(p)
    local G = LH1993_Guide
    local g = G and G.goal()
    if g and g.action and G.near(p) or LXLH.prompted(p) then return true end
    local M = LH1993_SHAFT -- la cabina del ascensor
    return M ~= nil and M.floorAt(p) ~= nil and M.floorAt(p) ~= 2 and not M.closed()
end
LXLH.goalAt = goalAt

-- Apunta, pega, o esta en medio de algo: no se lo arranca de ahi.
local function busy(hero)
    if hero:isAiming() or hero:isAttacking() then return true end
    local ok, n = pcall(function() return #ISTimedActionQueue.getTimedActionQueue(hero).queue end)
    return ok and n > 0
end

-- true, o false y el texto que dice por que.
function LXLH.canCall(p)
    local hero = LXLH.main()
    if not hero or hero:isDead() or hero:isAsleep() or hero:getVehicle() then return false, "UI_LXLH_busy" end
    if LXLH.gap(hero, p:getX(), p:getY()) > CALL or math.abs(hero:getZ() - p:getZ()) >= 0.5 then return false, "UI_LXLH_far" end
    if busy(hero) then return false, "UI_LXLH_busy" end
    return true
end

-- true: el boton era de la historia y el juego no lo recibe.
function LXLH.matePress(joypad, button)
    if button ~= Joypad.XButton or joypad.focus or isGamePaused() or LXLH.inScene() then return false end
    local p = getSpecificPlayer(joypad.player)
    if not p or p:isDead() or p:getVehicle() or not goalAt(p) then return false end
    local ok, why = LXLH.canCall(p)
    if not ok then
        LXLH.tell(joypad.player, why)
        return true
    end
    local hero = LXLH.main()
    LXLH.put(hero, p:getX(), p:getY(), p:getZ())
    LXLH.tell(0, "UI_LXLH_called")
    LH1993_Pad.fire("E")
    return true
end

local heldSince = {}

-- X mantenida, lejos del jugador 1: vuelve con el.
function LXLH.mateHold(controller, button, time)
    local joypad = controller.joypad
    local num = joypad and joypad.player
    if button ~= Joypad.XButton or not num or num == 0 or joypad.focus or isGamePaused() or time < HOLD then return false end
    local p = getSpecificPlayer(num)
    if not p or p:isDead() or not LXLH.on() or LXLH.inScene() or not LXLH.apartFromHero(p) then return false end
    if heldSince[num] and getTimestampMs() - heldSince[num] < 3000 then return true end
    heldSince[num] = getTimestampMs()
    LXLH.bring(p)
    return true
end
