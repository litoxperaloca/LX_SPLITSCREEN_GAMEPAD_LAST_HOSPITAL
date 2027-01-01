-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Clock.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Clock.lua", {
    {
        id = "noche_pareja",
        group = "cielo",
        count = 1,
        find = [=[
    if q == SKY[#SKY] then ]=],
        repl = [=[
    if q == SKY[#SKY] and LXLH.lite then q = { q[1], q[2], q[3], LXLH.NIGHT_LIGHT, q[5] }
    elseif q == SKY[#SKY] then ]=],
    },
    {
        id = "pelicula_que_se_ve",
        group = "cielo",
        count = 1,
        find = [=[
if LH1993_Clock.film then q = { 0, 1, 0, LH1993_Clock.film,]=],
        repl = [=[
if LH1993_Clock.film then q = { 0, 1, 0, math.max(LXLH.many(0, LXLH.FILM_LIGHT), LH1993_Clock.film),]=],
    },
    {
        id = "cielo_quieto_al_amanecer",
        group = "cielo",
        count = 1,
        find = [=[
if held then sky(md.evening and md.clock or nil)]=],
        repl = [=[
if held then sky(LXLH.skyHour(md))]=],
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
LXLH.tick("LH1993_Clock", function()]=],
    },
})
