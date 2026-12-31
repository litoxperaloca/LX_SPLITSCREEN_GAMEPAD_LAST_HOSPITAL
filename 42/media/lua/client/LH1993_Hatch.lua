-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Hatch.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Hatch.lua", {
    {
        id = "menu_contextual_del_protagonista",
        count = 1,
        find = [=[
Events.OnFillWorldObjectContextMenu.Add(function(n, context, objects)]=],
        repl = [=[
LXLH.onMenu(function(n, context, objects)]=],
    },
})
