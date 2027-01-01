-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Lamps.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Lamps.lua", {
    {
        id = "lamparas_cerca_de_cualquiera",
        group = "lamparas",
        count = 1,
        find = [=[
            if e.q[3] ~= z or math.abs(e.q[1] - x) > FAR or math.abs(e.q[2] - y) > FAR then drop(k);]=],
        repl = [=[
            if not LXLH.around(e.q, FAR) then drop(k);]=],
    },
    {
        id = "lamparas_nuevas_cerca_de_cualquiera",
        group = "lamparas",
        count = 1,
        find = [=[
        if q[3] == z and not lit[i] and n < MOST and math.abs(q[1] - x) < NEAR and math.abs(q[2] - y) < NEAR then
            local r, g, b, rad = look(m, q[4], i, z)
]=],
        repl = [=[
        if not lit[i] and n < LXLH.most(MOST) and LXLH.around(q, NEAR) then
            local r, g, b, rad = look(m, q[4], i, q[3])
]=],
    },
    {
        id = "ventanas_fijas",
        group = "luces_fijas",
        count = 1,
        find = [=[
    if now - sweepAt < 180 and now >= sweepAt then return end
]=],
        repl = [=[
    if LXLH.lite or now - sweepAt < 180 and now >= sweepAt then return end
]=],
    },
    {
        id = "ventanas_sin_reflector",
        group = "luces_fijas",
        count = 1,
        find = [=[
        if k == 3 then return BEAM[1]]=],
        repl = [=[
        if k == 3 and not LXLH.lite then return BEAM[1]]=],
    },
    {
        id = "lamparas_que_no_parpadean",
        group = "luces_fijas",
        count = 1,
        find = [=[
local function flicker(now)
]=],
        repl = [=[
local function flicker(now)
    if LXLH.lite then return end
]=],
    },
    {
        id = "lamparas_todas_juntas",
        count = 1,
        find = [=[
if new >= 6 then break end]=],
        repl = [=[
if new >= LXLH.many(6, 64) then break end]=],
    },
    {
        id = "lamparas_mas_espaciadas",
        count = 1,
        find = [=[
    if now - at < 200 and now >= at then return end
]=],
        repl = [=[
    if now - at < LXLH.many(200, 600) and now >= at then return end
]=],
    },
    {
        id = "luces_que_van_con_alguien",
        count = 1,
        find = [=[
for k, q in pairs(L.extra) do if not lit["x" .. k]]=],
        repl = [=[
for k, q in pairs(L.extra) do if LXLH.steady(k) and not lit["x" .. k]]=],
    },
    {
        id = "luces_en_calma",
        count = 1,
        find = [=[
if modeOf and modeOf ~= "half" and modeOf ~= "black" then sweep(now) end end)
]=],
        repl = [=[
if modeOf and modeOf ~= "half" and modeOf ~= "black" then sweep(now) end; LXLH.calm() end)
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
        id = "un_solo_reloj",
        count = "*",
        find = [=[
Events.OnTick.Add(function()]=],
        repl = [=[
LXLH.tick("LH1993_Lamps", function()]=],
    },
})
