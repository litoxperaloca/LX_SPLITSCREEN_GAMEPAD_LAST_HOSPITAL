-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Heli.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Heli.lua", {
    {
        id = "linea_roja_en_las_dos",
        count = 1,
        find = [=[
o:setHighlightColor(0, ColorInfo.new(1, 0.10 * a, 0.06 * a, 1)); o:setHighlighted(0, true, false)]=],
        repl = [=[
LXLH.highlight(o, ColorInfo.new(1, 0.10 * a, 0.06 * a, 1), true)]=],
    },
    {
        id = "llave_de_cualquiera",
        count = 1,
        find = [=[
p:getInventory():getItemFromTypeRecurse(ITEM)]=],
        repl = [=[
LXLH.find(p, ITEM)]=],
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
LXLH.tick("LH1993_Heli", function()]=],
    },
})
