-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Roof.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Roof.lua", {
    {
        id = "techo_con_memoria",
        group = "techo",
        count = 1,
        find = [=[
local function onMap(x, y, z)                                                     -- the room the map has there
]=],
        repl = [=[
local function onMap(x, y, z) return LXLH.remember("room", x, y, z, onMapNow) end
]=],
    },
    {
        id = "techo_buscar",
        group = "techo",
        count = 1,
        find = [=[
local function within(x, y, z) return z >= -1]=],
        repl = [=[
local onMapNow
local function within(x, y, z) return z >= -1]=],
    },
    {
        id = "techo_cuarto_del_mapa",
        group = "techo",
        count = 1,
        find = [=[
    local id
    pcall(function() local r = getWorld():getMetaGrid():getRoomAt(x, y, z); id = r and r:getID() end)
    return type(id) == "number" and id > 0 and id < 9007199254740991 and id or nil
end
]=],
        repl = [=[
function onMapNow(x, y, z)
    local id
    pcall(function() local r = getWorld():getMetaGrid():getRoomAt(x, y, z); id = r and r:getID() end)
    return type(id) == "number" and id > 0 and id < 9007199254740991 and id or nil
end
]=],
    },
    {
        id = "casillas_de_una_vez",
        count = 1,
        find = [=[
Events.LoadGridsquare.Add(function(]=],
        repl = [=[
LXLH.onSquare(function(]=],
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
        id = "un_solo_reloj",
        count = "*",
        find = [=[
Events.OnTick.Add(function()]=],
        repl = [=[
LXLH.tick("LH1993_Roof", function()]=],
    },
})
