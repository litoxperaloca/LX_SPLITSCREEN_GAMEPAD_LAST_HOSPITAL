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
