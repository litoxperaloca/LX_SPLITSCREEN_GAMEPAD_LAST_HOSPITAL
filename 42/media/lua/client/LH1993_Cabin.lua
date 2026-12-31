-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Cabin.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Cabin.lua", {
    {
        id = "protagonista",
        count = "*",
        find = [=[
getPlayer()]=],
        repl = [=[
LXLH.hero()]=],
    },
    {
        id = "lugar_en_su_mitad_x",
        count = "*",
        find = [=[
isoToScreenX(0, ]=],
        repl = [=[
LXLH.sx(]=],
    },
    {
        id = "lugar_en_su_mitad_y",
        count = "*",
        find = [=[
isoToScreenY(0, ]=],
        repl = [=[
LXLH.sy(]=],
    },
    {
        id = "su_zoom",
        count = "*",
        find = [=[
getCore():getZoom(0)]=],
        repl = [=[
LXLH.zoom()]=],
    },
    {
        id = "un_solo_reloj",
        count = "*",
        find = [=[
Events.OnTick.Add(function()]=],
        repl = [=[
LXLH.tick("LH1993_Cabin", function()]=],
    },
    {
        id = "imagenes_que_vuelven",
        count = "*",
        find = [=[
 getTexture(]=],
        repl = [=[
 LXLH.texture(]=],
    },
})
