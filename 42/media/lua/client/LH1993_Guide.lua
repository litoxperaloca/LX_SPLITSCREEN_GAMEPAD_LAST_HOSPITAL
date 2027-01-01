-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Guide.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Guide.lua", {
    {
        id = "camino_luz_del_objeto",
        count = 1,
        find = [=[
        if on then o:setHighlightColor(0, ColorInfo.new(COL[1] * (0.5 + a / 2), COL[2] * (0.5 + a / 2), COL[3] * (0.5 + a / 2), 1)) end
        o:setHighlighted(0, on, false)
]=],
        repl = [=[
        LXLH.highlight(o, on and ColorInfo.new(COL[1] * (0.5 + a / 2), COL[2] * (0.5 + a / 2), COL[3] * (0.5 + a / 2), 1) or nil, on)
]=],
    },
    {
        id = "camino_contorno",
        count = 1,
        find = [=[
        if on then o:setOutlineHighlightCol(0, ColorInfo.new(COL[1], COL[2], COL[3], a)) end
        o:setOutlineHighlight(0, on)
]=],
        repl = [=[
        LXLH.outline(o, on and ColorInfo.new(COL[1], COL[2], COL[3], a) or nil, on)
]=],
    },
    {
        id = "camino_apagar",
        group = "camino",
        count = 1,
        find = [=[
e.o:setHighlighted(0, false, false)]=],
        repl = [=[
LXLH.highlight(e.o, nil, false)]=],
    },
    {
        id = "camino_color",
        group = "camino",
        count = 2,
        find = [=[
e.o:setHighlightColor(0, ]=],
        repl = [=[
LXLH.tint(e.o, ]=],
    },
    {
        id = "camino_encender",
        group = "camino",
        count = 1,
        find = [=[
e.o:setHighlighted(0, true, false)]=],
        repl = [=[
LXLH.highlight(e.o, nil, true)]=],
    },
    {
        id = "camino_que_no_existe",
        count = 1,
        find = [=[
getTimestampMs() - (G.began or 0) > 3000 then G.began = getTimestampMs(); start() end]=],
        repl = [=[
getTimestampMs() - (G.began or 0) > LXLH.patience(goal) then G.began = getTimestampMs(); LXLH.tryAgain(goal); start() end]=],
    },
    {
        id = "un_cartel_por_boton",
        count = 1,
        find = [=[
local text = "[" .. G.key() .. "] " .. goal.action
]=],
        repl = [=[
local text = LXLH.offer(goal.action, G.key(), p)
]=],
    },
    {
        id = "puntos_sin_luz",
        group = "puntos",
        count = 1,
        find = [=[
local function light(o, on)
]=],
        repl = [=[
local function light(o, on)
    if LXLH.lite and on then return end
]=],
    },
    {
        id = "puntos_apagar",
        group = "puntos",
        count = 1,
        find = [=[
local function putOut(k, e)
    shown[k] = nil
]=],
        repl = [=[
local function putOut(k, e)
    shown[k] = nil
    if not e.o then return end
]=],
    },
    {
        id = "puntos_en_vez_de_piso",
        group = "puntos",
        count = 1,
        find = [=[
    local k = key(x, y) .. (piece and "p" .. piece or "")
]=],
        repl = [=[
    if LXLH.lite then return LXLH.dot(shown, x, y, key(x, y) .. "", pos, piece, last) end
    local k = key(x, y) .. (piece and "p" .. piece or "")
]=],
    },
    {
        id = "puntos_que_ya_no_van",
        group = "puntos",
        count = 1,
        find = [=[
    painted = now
    for k, e in pairs(shown) do
]=],
        repl = [=[
    painted = now
    if LXLH.lite then for k, e in pairs(shown) do if e.o or not e.on then putOut(k, e) end end return end
    for k, e in pairs(shown) do
        if not e.o then putOut(k, e) return end
]=],
    },
    {
        id = "puntos_dibujar",
        group = "puntos",
        count = 1,
        find = [=[
function G.draw(ui, w, h)                                                    -- the button, only when the player has come
]=],
        repl = [=[
function G.draw(ui, w, h)
    if LXLH.lite and goal and not goal.quiet then LXLH.drawWay(ui, w, h, shown, lit, floorOf()) end
]=],
    },
    {
        id = "busqueda_mas_repartida",
        group = "busqueda",
        count = 1,
        find = [=[
    while wave and n < 160 do
]=],
        repl = [=[
    while wave and n < LXLH.many(160, 100) do
]=],
    },
    {
        id = "busqueda_hasta_el_jugador",
        group = "busqueda",
        count = 1,
        find = [=[
local refresh
local function again(p)]=],
        repl = [=[
local function settled(p) return wave ~= nil and LXLH.reached(wave, key(where(p))) end
local refresh
local function again(p)]=],
    },
    {
        id = "busqueda_de_nuevo",
        group = "busqueda",
        count = 1,
        find = [=[
    for _ = 1, 8 do if wave and not nextOf[k] then spread() end end
]=],
        repl = [=[
    for _ = 1, LXLH.many(8, 1) do if wave and not nextOf[k] then spread() end end
]=],
    },
    {
        id = "busqueda_en_pausa",
        group = "busqueda",
        count = 1,
        find = [=[
        if wave then spread() end
]=],
        repl = [=[
        if wave and not settled(p) then spread() end
]=],
    },
    {
        id = "busqueda_lugar_elegido",
        group = "busqueda",
        count = 1,
        find = [=[
    if not wave and G.spot and not goal.only]=],
        repl = [=[
    if (not wave or settled(p)) and G.spot and not goal.only]=],
    },
    {
        id = "busqueda_lugar_a_la_vista",
        group = "busqueda",
        count = 1,
        find = [=[
    local g = not wave and G.spot
]=],
        repl = [=[
    local g = (not wave or settled(p)) and G.spot
]=],
    },
    {
        id = "busqueda_distancia",
        group = "busqueda",
        count = 1,
        find = [=[
if goal and G.costs and not wave then]=],
        repl = [=[
if goal and G.costs and (not wave or settled(p)) then]=],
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
        id = "protagonista_por_numero",
        count = "*",
        find = [=[
getSpecificPlayer(0)]=],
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
        id = "lo_que_ve",
        count = "*",
        find = [=[
isCanSee(0)]=],
        repl = [=[
isCanSee(LXLH.num())]=],
    },
    {
        id = "un_solo_reloj",
        count = "*",
        find = [=[
Events.OnTick.Add(function()]=],
        repl = [=[
LXLH.tick("LH1993_Guide", function()]=],
    },
})
