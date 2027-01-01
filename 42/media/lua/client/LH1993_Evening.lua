-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Evening.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Evening.lua", {
    {
        id = "ancho_de_la_pista",
        count = 2,
        find = [=[
math.min(660, w * 0.5)]=],
        repl = [=[
LXLH.wide(660, 0.5, w)]=],
    },
    {
        id = "casillas_de_una_vez",
        count = 1,
        find = [=[
Events.LoadGridsquare.Add(function(]=],
        repl = [=[
LXLH.onSquare(function(]=],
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
        id = "un_solo_reloj",
        count = "*",
        find = [=[
Events.OnTick.Add(function()]=],
        repl = [=[
LXLH.tick("LH1993_Evening", function()]=],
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
    {
        id = "en_cada_mitad",
        count = 1,
        find = [=[
function Screen:render()
]=],
        repl = [=[
function Screen:render() return LXLH.each(self, self.lxDraw) end
function Screen:lxDraw()
]=],
    },
})
