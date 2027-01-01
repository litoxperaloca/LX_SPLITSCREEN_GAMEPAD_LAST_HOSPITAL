-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Stage.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Stage.lua", {
    {
        id = "escena_empieza",
        group = "escena",
        count = 1,
        find = [=[
    protect(true)
    hideUI(st)
    S.guard(true)
]=],
        repl = [=[
    protect(true)
    LXLH.sceneBegin()
    LXLH.watchCover(ui)
    hideUI(st)
    S.guard(true)
]=],
    },
    {
        id = "escena_sigue",
        group = "escena",
        count = 1,
        find = [=[
function S.guard(force)
    local st = S.now
    if not st then return end
]=],
        repl = [=[
function S.guard(force)
    local st = S.now
    if not st then return end
    LXLH.sceneStep()
]=],
    },
    {
        id = "escena_termina",
        group = "escena",
        count = 1,
        find = [=[
    for _, e in ipairs(st.hidden or {}) do pcall(function() e:setVisible(true) end) end
    protect(false)
]=],
        repl = [=[
    for _, e in ipairs(st.hidden or {}) do pcall(function() e:setVisible(true) end) end
    protect(false)
    LXLH.sceneEnd()
]=],
    },
    {
        id = "historia_una_vez",
        count = 1,
        find = [=[
function S.story() return ModData.getOrCreate("LH1993_Story") end]=],
        repl = [=[
function S.story() return LXLH.story() end]=],
    },
    {
        id = "puntero_de_cada_uno_x",
        group = "puntero",
        count = 1,
        find = [=[
    function Pad.x() local x if Pad.on then x = Pad.at() end return x or getMouseX() end
]=],
        repl = [=[
    function Pad.x() local x if Pad.on or LXLH.isOther() then x = Pad.at() end return x or getMouseX() end
]=],
    },
    {
        id = "puntero_de_cada_uno_y",
        group = "puntero",
        count = 1,
        find = [=[
    function Pad.y() local _, y if Pad.on then _, y = Pad.at() end return y or getMouseY() end
]=],
        repl = [=[
    function Pad.y() local _, y if Pad.on or LXLH.isOther() then _, y = Pad.at() end return y or getMouseY() end
]=],
    },
    {
        id = "avisos_apilados_por_mitad",
        count = 1,
        find = [=[
local slots = {}
function S.slot(order, height, h, now)
]=],
        repl = [=[
local slotsOf = {}
function S.slot(order, height, h, now)
    local slots = slotsOf[LXLH.num()] or {}
    slotsOf[LXLH.num()] = slots
]=],
    },
    {
        id = "ancho_de_quien_habla",
        count = 1,
        find = [=[
local ph, pw, c = 132, math.min(720, w * 0.5), q.color or { 1, 0.82, 0.5 }]=],
        repl = [=[
local ph, pw, c = 132, LXLH.wide(720, 0.5, w), q.color or { 1, 0.82, 0.5 }]=],
    },
    {
        id = "renglones_recordados",
        count = 1,
        find = [=[
function S.wrap(s, font, width)
]=],
        repl = [=[
function S.wrap(s, font, width) return LXLH.wrap(S.cut, s, font, width) end
function S.cut(s, font, width)
]=],
    },
    {
        id = "avisos_debajo_de_las_tareas",
        count = 1,
        find = [=[
    y = math.max(y, math.floor(h * 0.012))
]=],
        repl = [=[
    y = math.max(y, LXLH.top(h))
]=],
    },
    {
        id = "menos_zombis_y_soldados",
        group = "menos",
        count = 1,
        find = [=[
    return v ~= nil and v[k] == 2
]=],
        repl = [=[
    return LXLH.fewer or v ~= nil and v[k] == 2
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
        id = "su_zoom",
        count = "*",
        find = [=[
getCore():getZoom(0)]=],
        repl = [=[
LXLH.zoom()]=],
    },
    {
        id = "un_solo_reloj",
        count = "*",
        find = [=[
Events.OnTick.Add(function()]=],
        repl = [=[
LXLH.tick("LH1993_Stage", function()]=],
    },
})
