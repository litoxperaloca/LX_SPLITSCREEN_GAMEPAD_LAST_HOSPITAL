-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Searchlights.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Searchlights.lua", {
    {
        id = "reflectores_con_menos_pasos",
        group = "reflectores",
        count = 1,
        find = [=[
        if now - sweepAt > 130 or now < sweepAt then
]=],
        repl = [=[
        if now - sweepAt > LXLH.SWEEP or now < sweepAt then
]=],
    },
    {
        id = "reflectores_de_a_dos_casillas",
        group = "reflectores",
        count = 1,
        find = [=[
        local x, y = math.floor(q[1] + math.sin(a) * q[3]), math.floor(q[2] + math.sin(a * 1.7 + 1) * q[4])
        local near = dark and math.abs(x - p:getX()) < 46 and math.abs(y - p:getY()) < 46 and cell:getGridSquare(x, y, 0) ~= nil
]=],
        repl = [=[
        local x, y = math.floor((q[1] + math.sin(a) * q[3]) / 2) * 2, math.floor((q[2] + math.sin(a * 1.7 + 1) * q[4]) / 2) * 2
        local near = dark and LXLH.inSight(cell, x, y)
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
LXLH.tick("LH1993_Searchlights", function()]=],
    },
})
