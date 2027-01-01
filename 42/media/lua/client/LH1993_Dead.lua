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
        id = "menos_zombis_por_piso",
        group = "menos",
        count = 1,
        find = [=[
return easy() and math.floor(FULL[z] * 0.5) or FULL[z] end]=],
        repl = [=[
return easy() and math.floor(FULL[z] * LXLH.share()) or FULL[z] end]=],
    },
    {
        id = "zombis_de_a_pocos",
        group = "de_a_pocos",
        count = 1,
        find = [=[
.. n + N.crowd(p, lv, full(lv) - n))]=],
        repl = [=[
.. n + LXLH.gradually(lv, full(lv) - n, function(k) return N.crowd(p, lv, k) end))]=],
    },
    {
        id = "zombis_que_estan_llegando",
        group = "de_a_pocos",
        count = 1,
        find = [=[
    return full(z) - n - #(]=],
        repl = [=[
    return full(z) - n - LXLH.coming(z) - #(]=],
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
