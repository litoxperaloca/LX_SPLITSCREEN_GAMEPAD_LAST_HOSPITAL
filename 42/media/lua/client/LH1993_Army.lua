-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Army.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Army.lua", {
    {
        id = "cada_uno_con_su_punteria",
        group = "soldados",
        count = 1,
        find = [=[
local downed = {}                                                                -- the dead of the yard who are still falling
]=],
        repl = [=[
local downed = {}                                                                -- the dead of the yard who are still falling
local function inHand(num, f)                                                    -- el pulso, el blanco y las balas de ese jugador mientras corre f
    if num == 0 then return f() end
    local his, mine = LXLH.memory("army", num), { steady, aimed, ammo }
    steady, aimed, ammo = his[1] or { v = 0 }, his[2], his[3]
    local ok, r = pcall(f)
    his[1], his[2], his[3] = steady, aimed, ammo
    steady, aimed, ammo = mine[1], mine[2], mine[3]
    if not ok then error(r, 0) end
    return r
end
]=],
    },
    {
        id = "blanco_que_ve_cada_uno",
        group = "soldados",
        count = 1,
        find = [=[
        if m.st ~= "dead" and m.los then
            local sx, sy = isoToScreenX(0,]=],
        repl = [=[
        if m.st ~= "dead" and (m.los or LXLH.two() and CH.sees(m.x, m.y, m.z)) then
            local sx, sy = isoToScreenX(0,]=],
    },
    {
        id = "blanco_con_su_mando",
        group = "soldados",
        count = 1,
        find = [=[
local e = LH1993_Pad.on and LH1993_Pad.err(p, m.x, m.y) * (24 + 52 / z)]=],
        repl = [=[
local e = (LH1993_Pad.on or LXLH.isOther()) and LH1993_Pad.err(p, m.x, m.y) * (24 + 52 / z)]=],
    },
    {
        id = "golpes_de_los_dos",
        group = "soldados",
        count = 1,
        find = [=[
    if p ~= getPlayer() or S.now or not men and not yardMen(p) then return end
]=],
        repl = [=[
    if not LXLH.isLocalPerson(p) or S.now or not men and not yardMen(p) then return end
]=],
    },
    {
        id = "golpes_de_los_dos_evento",
        group = "soldados",
        count = 1,
        find = [=[
Events.OnWeaponSwing.Add(function(p, w) pcall(A.swing, p, w) end)]=],
        repl = [=[
Events.OnWeaponSwing.Add(function(p, w) if LXLH.isLocalPerson(p) then pcall(LXLH.as, p:getPlayerNum(), A.swing, p, w) end end)]=],
    },
    {
        id = "quien_recibe_el_tiro",
        group = "soldados",
        count = 1,
        find = [=[
        lastHurt, redAt = now, now
]=],
        repl = [=[
        lastHurt, redAt, A.redNum = now, now, LXLH.num()
]=],
    },
    {
        id = "rojo_solo_en_su_mitad",
        group = "soldados",
        count = 1,
        find = [=[
            if redAt and now - redAt < 600]=],
        repl = [=[
            if redAt and A.redNum == LXLH.num() and now - redAt < 600]=],
    },
    {
        id = "tiros_de_los_dos",
        group = "soldados",
        count = 1,
        find = [=[
    shots(p, a, t, now)
    look(p, now)
    aimed = nil
    pcall(function() local it = p:getPrimaryHandItem(); if it and it:isRanged() and p:isAiming() then aimed = under(p) end end)
    calmer(p, aimed, dt)
    if aimed then LH1993_AIMRED = now else LH1993_AIMRED = nil end
]=],
        repl = [=[
    look(p, now)
    A.aims(a, t, dt, now)
]=],
    },
    {
        id = "tiros_de_los_dos_funcion",
        group = "soldados",
        count = 1,
        find = [=[
function A.tick(p, dt, now)
]=],
        repl = [=[
local function aims(p, a, t, dt, now)
    shots(p, a, t, now)
    aimed = nil
    pcall(function() local it = p:getPrimaryHandItem(); if it and it:isRanged() and p:isAiming() then aimed = under(p) end end)
    calmer(p, aimed, dt)
end
function A.aims(a, t, dt, now)                                                   -- cada uno con su arma, sea o no el que persiguen
    LXLH.as(0, aims, LXLH.main(), a, t, dt, now)
    LH1993_AIMRED = aimed and now or nil
    LXLH.eachMate(function(q, num) inHand(num, function() aims(q, a, t, dt, now) end) end)
end
function A.exposed(q)                                                            -- cuanto lo buscan los soldados; nil: en ese piso no hay
    local z = floorOf(q)
    if not men then return z == 4 and 1 or z == 3 and 2 or A.held(z, A.clock()) and 3 or nil end
    if z ~= level then return end
    local near = A.inBooth(q) and 60 or 99
    for _, m in ipairs(men) do if m.st ~= "dead" then near = math.min(near, dist(q, m.x, m.y) + (A.inBooth(q) and 60 or 0)) end end
    return near
end
function A.tick(p, dt, now)
]=],
    },
    {
        id = "tiros_en_el_patio",
        group = "soldados",
        count = 1,
        find = [=[
    aimed = nil
    if not yardMen(p) then LH1993_AIMRED = nil; ammo = nil return end
    shots(p, state(), A.clock(), now)
    pcall(function() local it = p:getPrimaryHandItem(); if it and it:isRanged() and p:isAiming() then aimed = under(p) end end)
    calmer(p, aimed, dt)
    LH1993_AIMRED = aimed and now or nil
]=],
        repl = [=[
    aimed = nil
    if not yardMen(p) then LH1993_AIMRED = nil; ammo = nil return end
    A.aims(state(), A.clock(), dt, now)
]=],
    },
    {
        id = "a_quien_persiguen",
        group = "soldados",
        count = 1,
        find = [=[
    local ok, err = pcall(function() A.tick(p, dt, now); A.yardTick(p, dt, now) end)
]=],
        repl = [=[
    local ok, err = pcall(function()
        local q = LXLH.prey("army", A.exposed)
        LXLH.as(q:getPlayerNum(), A.tick, q, dt, now)
        q = LXLH.preyNow("yard")
        LXLH.as(q:getPlayerNum(), A.yardTick, q, dt, now)
    end)
]=],
    },
    {
        id = "mira_de_cada_mitad",
        group = "soldados",
        count = 1,
        find = [=[
local draw0 = CH.draw
function CH.draw(ui, w, h, now)
    pcall(landing, ui, now)
]=],
        repl = [=[
local draw0, draw1 = CH.draw, nil
function CH.draw(ui, w, h, now) return inHand(LXLH.num(), function() return draw1(ui, w, h, now) end) end
function draw1(ui, w, h, now)
    pcall(landing, ui, now)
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
LXLH.tick("LH1993_Army", function()]=],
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
