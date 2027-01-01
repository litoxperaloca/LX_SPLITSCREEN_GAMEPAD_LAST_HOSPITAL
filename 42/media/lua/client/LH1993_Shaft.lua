-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Shaft.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Shaft.lua", {
    {
        id = "un_cartel_por_boton",
        count = 1,
        find = [=[
local text = "[" .. G.key() .. "] " .. T("Shaft_In")
]=],
        repl = [=[
local text = LXLH.offer(T("Shaft_In"), G.key(), p, true)
]=],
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
        id = "protagonista_por_numero",
        count = "*",
        find = [=[
getSpecificPlayer(0)]=],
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
        id = "boton_sin_doble_parentesis",
        count = "*",
        find = [=[
"[" .. G.key() .. "] "]=],
        repl = [=[
LXLH.key(G.key())]=],
    },
    {
        id = "un_solo_reloj",
        count = "*",
        find = [=[
Events.OnTick.Add(function()]=],
        repl = [=[
LXLH.tick("LH1993_Shaft", function()]=],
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
