-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Steps.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Steps.lua", {
    {
        id = "bidon_de_cualquiera",
        count = 1,
        find = [=[
p:getInventory():getItemFromTypeRecurse("Base.PetrolCan")]=],
        repl = [=[
LXLH.find(p, "Base.PetrolCan")]=],
    },
    {
        id = "cosas_de_cualquiera",
        group = "cosas",
        count = 1,
        find = [=[
    if inv:getItemFromTypeRecurse(q[1]) then return true end
    for _, n in ipairs(q[3] or {}) do if inv:getItemFromTypeRecurse(n) then return true end end
]=],
        repl = [=[
    if LXLH.find(p, q[1]) then return true end
    for _, n in ipairs(q[3] or {}) do if LXLH.find(p, n) then return true end end
]=],
    },
    {
        id = "gastar_cosas_de_cualquiera",
        group = "cosas",
        count = 1,
        find = [=[
    local it = inv:getItemFromTypeRecurse(q[1])
    for _, n in ipairs(q[3] or {}) do it = it or inv:getItemFromTypeRecurse(n) end
]=],
        repl = [=[
    local it = LXLH.find(p, q[1])
    for _, n in ipairs(q[3] or {}) do it = it or LXLH.find(p, n) end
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
        id = "un_solo_reloj",
        count = "*",
        find = [=[
Events.OnTick.Add(function()]=],
        repl = [=[
LXLH.tick("LH1993_Steps", function()]=],
    },
})
