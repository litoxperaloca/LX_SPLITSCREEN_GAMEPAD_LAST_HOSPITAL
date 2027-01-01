-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Pad.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Pad.lua", {
    {
        id = "boton_de_cada_mando",
        group = "mandos",
        count = 1,
        find = [=[
local function press(c, b)
    Pad.id = c.id
    held[b] = true
]=],
        repl = [=[
local function press(c, b)
    local num = c.joypad and c.joypad.player
    if not num and LH1993_INTRO then return true end
    if num and num > 0 and not scene() and not menu() then return LXLH.matePress(c.joypad, b) end
    Pad.id = c.id
    LXLH.hold(held, c.id, b, true)
]=],
    },
    {
        id = "soltar_todo",
        group = "mandos",
        count = 1,
        find = [=[
    Pad.on, Pad.keys, Pad.btn, was, held, anchor = false, {}, {}, {}, {}, nil
]=],
        repl = [=[
    Pad.on, Pad.keys, Pad.btn, was, held, anchor = false, {}, {}, {}, {}, nil
    LXLH.letGo()
]=],
    },
    {
        id = "quien_manda",
        group = "mandos",
        count = 1,
        find = [=[
    local id = Pad.id
    if not id then local j = getJoypadData and getJoypadData(0); id = j and j.id ~= -1 and j.id or nil; Pad.id = id end
    if not id then return end
]=],
        repl = [=[
    local id = Pad.id
    if not id then local j = getJoypadData and getJoypadData(0); id = j and j.id ~= -1 and j.id or nil; Pad.id = id end
    local shared = scene() or menu() ~= nil
    id = LXLH.padOf(id, shared)
    Pad.id = id
    if not id then if Pad.on then rest() end return end
]=],
    },
    {
        id = "sticks_de_los_dos",
        group = "mandos",
        count = 1,
        find = [=[
    local lx, ly, ax, ay = getJoypadMovementAxisX(id), getJoypadMovementAxisY(id), getJoypadAimingAxisX(id), getJoypadAimingAxisY(id)
    local rt, lt = isJoypadRTPressed(id), isJoypadLTPressed(id)
]=],
        repl = [=[
    local lx, ly, ax, ay, ids = LXLH.sticks(id, shared)
    local rt, lt = LXLH.any(ids, isJoypadRTPressed), LXLH.any(ids, isJoypadLTPressed)
]=],
    },
    {
        id = "cruceta_left",
        group = "mandos",
        count = "*",
        find = [=[
isJoypadLeft(id)]=],
        repl = [=[
LXLH.any(ids, isJoypadLeft)]=],
    },
    {
        id = "cruceta_right",
        group = "mandos",
        count = "*",
        find = [=[
isJoypadRight(id)]=],
        repl = [=[
LXLH.any(ids, isJoypadRight)]=],
    },
    {
        id = "cruceta_up",
        group = "mandos",
        count = "*",
        find = [=[
isJoypadUp(id)]=],
        repl = [=[
LXLH.any(ids, isJoypadUp)]=],
    },
    {
        id = "cruceta_down",
        group = "mandos",
        count = "*",
        find = [=[
isJoypadDown(id)]=],
        repl = [=[
LXLH.any(ids, isJoypadDown)]=],
    },
    {
        id = "soltar_boton_de_cada_mando",
        group = "mandos",
        count = 1,
        find = [=[
        held[b] = nil
        if held.eaten and held.eaten[b] then held.eaten[b] = nil return end
]=],
        repl = [=[
        LXLH.hold(held, self.id, b, false)
        local mark = self.id * 100 + b
        if held.eaten and held.eaten[mark] then held.eaten[mark] = nil return end
]=],
    },
    {
        id = "boton_nuestro_de_cada_mando",
        group = "mandos",
        count = 1,
        find = [=[
held.eaten = held.eaten or {}; held.eaten[b] = true return end
]=],
        repl = [=[
held.eaten = held.eaten or {}; held.eaten[self.id * 100 + b] = true return end
]=],
    },
    {
        id = "boton_mantenido",
        group = "mandos",
        count = 1,
        find = [=[
        if held.eaten and held.eaten[b] or scene() then return end
]=],
        repl = [=[
        if held.eaten and held.eaten[self.id * 100 + b] or scene() or LXLH.mateHold(self, b, t) then return end
]=],
    },
    {
        id = "cuaderno_cerrado_por_cualquiera",
        group = "mandos",
        count = 1,
        find = [=[
    local j = getJoypadData and getJoypadData(0)
    local m = MainScreen and MainScreen.instance
    if j and m and m.inGame and j.focus == m and not m:isVisible() then j.inMainMenu = false; j.focus = nil; JoypadState.restoreAllFocus() end
]=],
        repl = [=[
    local m = MainScreen and MainScreen.instance
    if m and m.inGame and not m:isVisible() then LXLH.menuShut(m) end
]=],
    },
    {
        id = "protagonista",
        count = "*",
        find = [=[
getPlayer()]=],
        repl = [=[
LXLH.hero()]=],
    },
    {
        id = "lugar_en_su_mitad_x",
        count = "*",
        find = [=[
isoToScreenX(0, ]=],
        repl = [=[
LXLH.sx(]=],
    },
    {
        id = "lugar_en_su_mitad_y",
        count = "*",
        find = [=[
isoToScreenY(0, ]=],
        repl = [=[
LXLH.sy(]=],
    },
    {
        id = "ancho_de_su_mitad",
        count = "*",
        find = [=[
getCore():getScreenWidth()]=],
        repl = [=[
LXLH.w()]=],
    },
    {
        id = "alto_de_su_mitad",
        count = "*",
        find = [=[
getCore():getScreenHeight()]=],
        repl = [=[
LXLH.h()]=],
    },
    {
        id = "imagenes_que_vuelven",
        count = "*",
        find = [=[
 getTexture(]=],
        repl = [=[
 LXLH.texture(]=],
    },
})
