-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Morning.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Morning.lua", {
    {
        id = "ronda_sin_revisar_todo_siempre",
        count = 1,
        find = [=[
W.clean(); if W.early(S.story()) then W.tables(300) end]=],
        repl = [=[
if LXLH.turn("strays", 500) then W.clean() end; if W.early(S.story()) then W.tables(LXLH.many(300, 40)) end]=],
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
LXLH.tick("LH1993_Morning", function()]=],
    },
})
