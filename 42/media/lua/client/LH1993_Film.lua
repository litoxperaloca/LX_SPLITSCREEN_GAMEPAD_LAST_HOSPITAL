-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Film.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Film.lua", {
    {
        id = "pelicula_en_las_dos_mitades",
        count = 1,
        find = [=[
    shot.run(ui, f, t, dt)
    particles(ui, f)
]=],
        repl = [=[
    LXLH.twice(ui, function() shot.run(ui, f, t, dt); particles(ui, f) end)
]=],
    },
    {
        id = "camara_oculta_en_las_dos",
        count = 1,
        find = [=[
    p:setAlphaAndTarget(0, 0.0)
]=],
        repl = [=[
    LXLH.alpha(p, 0.0)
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
        id = "imagenes_que_se_sueltan",
        count = "*",
        find = [=[
local tex = {}
]=],
        repl = [=[
local tex = LXLH.pictures()
]=],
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
