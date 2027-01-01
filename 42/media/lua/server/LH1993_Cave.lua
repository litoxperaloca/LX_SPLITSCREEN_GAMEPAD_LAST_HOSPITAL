-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/server/LH1993_Cave.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/server/LH1993_Cave.lua", {
    {
        id = "casilla_de_la_carpa",
        count = 1,
        find = [=[
Events.LoadGridsquare.Add(onSquare)]=],
        repl = [=[
LXLH.onSquareAt(LH1993_LAND.tent[1], LH1993_LAND.tent[2], onSquare)]=],
    },
})
