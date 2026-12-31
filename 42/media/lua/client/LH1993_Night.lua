-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Night.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Night.lua", {
    {
        id = "muebles_en_las_dos_mitades",
        count = 1,
        find = [=[
    falling(self, t)
    if t > LANDED]=],
        repl = [=[
    LXLH.twice(self, falling, self, t)
    if t > LANDED]=],
    },
    {
        id = "muertos_lejos_de_los_dos",
        count = 1,
        find = [=[
return math.abs(x - p:getX()) + math.abs(y - p:getY()) > (far or 15) and freeSq(x, y, z)]=],
        repl = [=[
return LXLH.apart(p, x, y, z) > (far or 15) and freeSq(x, y, z)]=],
    },
    {
        id = "muertos_fuera_de_la_vista",
        count = 1,
        find = [=[
and not (far and LH1993_CHANCE and LH1993_CHANCE.sees(x, y, z))]=],
        repl = [=[
and not ((far or LXLH.two()) and LH1993_CHANCE and LH1993_CHANCE.sees(x, y, z))]=],
    },
    {
        id = "fuerzas_de_cada_uno",
        count = 1,
        find = [=[
            if not S.now then firm(p, now); breath(p); shutStairs(p); heaps(now) end
]=],
        repl = [=[
            if not S.now then
                firm(p, now); breath(p); shutStairs(p); heaps(now)
                LXLH.eachMate(function(q, num)                                    -- lo que se recuerda de cada uno, en su lugar mientras le toca
                    local his, mine = LXLH.memory("night", num), { breathWas, beside }
                    breathWas, beside = his[1], his[2]
                    pcall(function() firm(q, now); breath(q); shutStairs(q) end)
                    his[1], his[2] = breathWas, beside
                    breathWas, beside = mine[1], mine[2]
                end)
            end
]=],
    },
    {
        id = "cada_piso_con_sus_muertos",
        count = 1,
        find = [=[
            if lv >= 0 and lv <= 3 and math.abs(z - lv) < 0.05 and not md.run then LH1993_DEAD.floor(p, lv, now, b) end
]=],
        repl = [=[
            if lv >= 0 and lv <= 3 and math.abs(z - lv) < 0.05 and not md.run then LH1993_DEAD.floor(p, lv, now, b) end
            if not md.run then
                LXLH.eachMate(function(q)
                    local l = LXLH.level(q)
                    if l ~= lv and l >= 0 and l <= 3 and math.abs(q:getZ() - l) < 0.05 then LH1993_DEAD.floor(q, l, now, b) end
                end)
            end
]=],
    },
    {
        id = "ancho_del_consejo",
        count = 1,
        find = [=[
math.min(400 * h / 1080 + 80, w * 0.34)]=],
        repl = [=[
LXLH.wide(400 * h / 1080 + 80, 0.34, w)]=],
    },
    {
        id = "granada_de_cualquiera",
        count = 1,
        find = [=[
p:getInventory():getItemFromTypeRecurse("Base.LH1993_Grenade")]=],
        repl = [=[
LXLH.find(p, "Base.LH1993_Grenade")]=],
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
        id = "un_solo_reloj",
        count = "*",
        find = [=[
Events.OnTick.Add(function()]=],
        repl = [=[
LXLH.tick("LH1993_Night", function()]=],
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
