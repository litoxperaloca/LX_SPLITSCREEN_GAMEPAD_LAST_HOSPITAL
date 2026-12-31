-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Dead.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Dead.lua", {
    {
        id = "corredores_lejos_de_los_dos",
        count = 1,
        find = [=[
math.abs(q[1] - p:getX()) + math.abs(q[2] - p:getY()) > far]=],
        repl = [=[
LXLH.apart(p, q[1], q[2], lv) > far]=],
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
