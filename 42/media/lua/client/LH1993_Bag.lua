-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Bag.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Bag.lua", {
    {
        id = "bolsa_de_cualquiera",
        group = "bolsa",
        count = 1,
        find = [=[
function B.has(p) return p:getInventory():getItemFromTypeRecurse(ITEM) ~= nil end]=],
        repl = [=[
function B.has(p) return LXLH.find(p, ITEM) ~= nil end]=],
    },
    {
        id = "bisturi_de_cualquiera",
        count = 1,
        find = [=[
p:getInventory():getItemFromTypeRecurse("Base.Scalpel")]=],
        repl = [=[
LXLH.find(p, "Base.Scalpel")]=],
    },
    {
        id = "bolsa_en_el_piso",
        group = "bolsa",
        count = 1,
        find = [=[
getPlayer():getInventory():getItemFromTypeRecurse(ITEM)]=],
        repl = [=[
LXLH.find(LXLH.hero(), ITEM)]=],
    },
    {
        id = "protagonista",
        count = "*",
        find = [=[
getPlayer()]=],
        repl = [=[
LXLH.hero()]=],
    },
})
