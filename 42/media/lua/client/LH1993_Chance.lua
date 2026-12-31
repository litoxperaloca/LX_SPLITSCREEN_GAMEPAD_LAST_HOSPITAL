-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Chance.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Chance.lua", {
    {
        id = "lo_ve_cualquiera",
        count = 1,
        find = [=[
yes = g:isCanSee(0)]=],
        repl = [=[
yes = LXLH.sees(g)]=],
    },
    {
        id = "destornillador_de_cualquiera",
        count = 1,
        find = [=[
p:getInventory():getItemFromTypeRecurse("Base.Screwdriver")]=],
        repl = [=[
LXLH.find(p, "Base.Screwdriver")]=],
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
LXLH.tick("LH1993_Chance", function()]=],
    },
})
