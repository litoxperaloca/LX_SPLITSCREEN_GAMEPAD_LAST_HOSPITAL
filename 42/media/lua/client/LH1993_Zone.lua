-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Zone.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Zone.lua", {
    {
        id = "tarjeta_de_cualquiera",
        count = 1,
        find = [=[
p:getInventory():getItemFromTypeRecurse(CARD)]=],
        repl = [=[
LXLH.find(p, CARD)]=],
    },
    {
        id = "menos_zombis_en_la_cuarentena",
        group = "menos",
        count = 1,
        find = [=[
if Z.mode() == "plain" then N.crowd(p, 2, DEAD) end]=],
        repl = [=[
if Z.mode() == "plain" then N.crowd(p, 2, LXLH.fewer and math.floor(DEAD * LXLH.share()) or DEAD) end]=],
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
LXLH.tick("LH1993_Zone", function()]=],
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
