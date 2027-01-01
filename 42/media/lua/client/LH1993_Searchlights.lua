-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Searchlights.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Searchlights.lua", {
    {
        id = "reflectores_quietos",
        count = 1,
        find = [=[
local function sweep(now)
    local p, cell = getPlayer(), getCell()
    if not p or not cell then return end
]=],
        repl = [=[
local function sweep(now)
    local p, cell = getPlayer(), getCell()
    if not p or not cell then return end
    if LXLH.lite then for i, m in pairs(moving) do cell:removeLamppost(m.l); moving[i] = nil end return end
]=],
    },
    {
        id = "reflectores_cerca_de_cualquiera",
        count = 1,
        find = [=[
math.abs(x - p:getX()) < 46 and math.abs(y - p:getY()) < 46 and]=],
        repl = [=[
LXLH.close(x, y, 46) and]=],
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
LXLH.tick("LH1993_Searchlights", function()]=],
    },
})
