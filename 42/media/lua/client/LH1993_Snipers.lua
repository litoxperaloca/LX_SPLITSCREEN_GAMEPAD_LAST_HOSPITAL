-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Snipers.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Snipers.lua", {
    {
        id = "apuntan_al_que_salio",
        group = "torres",
        count = 1,
        find = [=[
    local ok, err = pcall(tick, p, now)
]=],
        repl = [=[
    local q = LXLH.prey("snipers", function(one) return H.out(one) and one:getPlayerNum() or nil end)
    local ok, err = pcall(LXLH.as, q:getPlayerNum(), tick, q, now)
]=],
    },
    {
        id = "segundo_tiro_al_acompaniante",
        group = "torres",
        count = 1,
        find = [=[
        LH1993_MorguePlay(free() and "xe_again" or "sn_back")
]=],
        repl = [=[
        if LXLH.isOther() then LXLH.fall(p) else LH1993_MorguePlay(free() and "xe_again" or "sn_back") end
]=],
    },
    {
        id = "laser_en_quien_apuntan",
        group = "torres",
        count = 1,
        find = [=[
    local p = getPlayer()
    if p and not pcall(H.draw, self, p, getTimestampMs()) then aim.tower = nil end
]=],
        repl = [=[
    local p = LXLH.preyNow("snipers")
    if p and not pcall(H.draw, self, p, getTimestampMs()) then aim.tower = nil end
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
        id = "un_solo_reloj",
        count = "*",
        find = [=[
Events.OnTick.Add(function()]=],
        repl = [=[
LXLH.tick("LH1993_Snipers", function()]=],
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
function Laser:render()
]=],
        repl = [=[
function Laser:render() return LXLH.each(self, self.lxDraw) end
function Laser:lxDraw()
]=],
    },
})
