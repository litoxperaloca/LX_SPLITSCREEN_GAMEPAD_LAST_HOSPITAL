-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Hours.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Hours.lua", {
    {
        id = "fuego_en_pantalla_ancho",
        count = 1,
        find = [=[
if a < -m or b < -m or a > c:getScreenWidth() + m or b > c:getScreenHeight() + m * 3 then return false end]=],
        repl = [=[
if a < -m or b < -m or a > LXLH.half() + m or b > c:getScreenHeight() + m * 3 then return false end]=],
    },
    {
        id = "fuego_quema_a_los_dos",
        count = 1,
        find = [=[
    if hurtAt > now + 5000 then hurtAt = 0 end
]=],
        repl = [=[
    if hurtAt > now + 5000 then hurtAt = 0 end
    LXLH.eachMate(function(q, num)
        if math.abs(q:getZ() - z) < 0.2 and burning[key(math.floor(q:getX()), math.floor(q:getY()), z)] then LXLH.burn(q, num, now) end
    end)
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
        id = "ancho_de_su_mitad",
        count = "*",
        find = [=[
getCore():getScreenWidth()]=],
        repl = [=[
LXLH.w()]=],
    },
    {
        id = "alto_de_su_mitad",
        count = "*",
        find = [=[
getCore():getScreenHeight()]=],
        repl = [=[
LXLH.h()]=],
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
        id = "lo_que_ve",
        count = "*",
        find = [=[
isCanSee(0)]=],
        repl = [=[
isCanSee(LXLH.num())]=],
    },
    {
        id = "lo_que_podria_ver",
        count = "*",
        find = [=[
isCouldSee(0)]=],
        repl = [=[
isCouldSee(LXLH.num())]=],
    },
    {
        id = "un_solo_reloj",
        count = "*",
        find = [=[
Events.OnTick.Add(function()]=],
        repl = [=[
LXLH.tick("LH1993_Hours", function()]=],
    },
    {
        id = "imagenes_que_vuelven",
        count = "*",
        find = [=[
 getTexture(]=],
        repl = [=[
 LXLH.texture(]=],
    },
    {
        id = "en_cada_mitad",
        count = 1,
        find = [=[
function Board:render()
]=],
        repl = [=[
function Board:render() return LXLH.each(self, self.lxDraw) end
function Board:lxDraw()
]=],
    },
})
