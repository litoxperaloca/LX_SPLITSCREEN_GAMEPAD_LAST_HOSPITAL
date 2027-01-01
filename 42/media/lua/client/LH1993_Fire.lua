-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Fire.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Fire.lua", {
    {
        id = "menos_llamas",
        count = 1,
        find = [=[
LH1993_HOURS.nearest(l, p, 150)]=],
        repl = [=[
LH1993_HOURS.nearest(l, p, LXLH.many(150, 50))]=],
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
        id = "lo_que_ve",
        count = "*",
        find = [=[
isCanSee(0)]=],
        repl = [=[
isCanSee(LXLH.num())]=],
    },
})
