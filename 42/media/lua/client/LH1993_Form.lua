-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Form.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Form.lua", {
    {
        id = "pelea_a_quien_tiran",
        group = "puente",
        count = 1,
        find = [=[
    if cover and (p:getVehicle() or p:isDead()) then cover = nil end
]=],
        repl = [=[
    if cover and (p:getVehicle() or p:isDead()) then cover = nil end
    local target = LXLH.prey("form", function(q) return dist(q, 1139, 5172) end)
]=],
    },
    {
        id = "pelea_de_los_dos",
        group = "puente",
        count = 1,
        find = [=[
    for _, m in ipairs(men) do
        local d = dist(p, m.x, m.y)
        if m.st == "dead" then
            if m.fell]=],
        repl = [=[
    LXLH.eachMate(function(q, num)                                               -- los tiros de los demas
        local his, mine = LXLH.memory("form", num), { aimed, ammo }
        aimed, ammo = nil, his[2]
        pcall(function() if handGun(q) and q:isAiming() then aimed = under(q) end end)
        pcall(shots, q, now)
        his[1], his[2] = aimed, ammo
        aimed, ammo = mine[1], mine[2]
    end)
    local hero, heroCover = p, cover
    for _, m in ipairs(men) do
        local p, cover = target, target == hero and heroCover or nil
        local d = dist(p, m.x, m.y)
        if m.st == "dead" then
            if m.fell]=],
    },
    {
        id = "cobertura_del_protagonista",
        group = "puente",
        count = 1,
        find = [=[
    local k = guarded(p)
    if cover then ]=],
        repl = [=[
    local k = guarded(p)
    if cover and p == LXLH.main() then ]=],
    },
    {
        id = "blanco_con_su_mando",
        group = "puente",
        count = 1,
        find = [=[
local e = LH1993_Pad.on and LH1993_Pad.err(p, m.x, m.y) * (52 + 90 / z)]=],
        repl = [=[
local e = (LH1993_Pad.on or LXLH.isOther()) and LH1993_Pad.err(p, m.x, m.y) * (52 + 90 / z)]=],
    },
    {
        id = "mira_de_cada_mitad",
        group = "puente",
        count = 1,
        find = [=[
    draw0(ui, w, h, now)
    if not fight() then return end
]=],
        repl = [=[
    draw0(ui, w, h, now)
    if not fight() then return end
    local aimed, cover = aimed, cover
    if LXLH.isOther() then aimed, cover = LXLH.memory("form", LXLH.num())[1], nil end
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
LXLH.tick("LH1993_Form", function()]=],
    },
})
