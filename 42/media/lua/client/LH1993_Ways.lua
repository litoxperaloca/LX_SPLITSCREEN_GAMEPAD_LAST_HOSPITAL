-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Ways.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Ways.lua", {
    {
        id = "herramienta_de_cualquiera",
        count = 1,
        find = [=[
    for _, n in ipairs(l) do if p:getInventory():getItemFromTypeRecurse(n) then return n end end
]=],
        repl = [=[
    for _, n in ipairs(l) do if LXLH.find(p, n) then return n end end
]=],
    },
    {
        id = "bidon_de_cualquiera_al_cargar",
        group = "bidon",
        count = 1,
        find = [=[
not getPlayer():getInventory():getItemFromTypeRecurse("Base.PetrolCan")]=],
        repl = [=[
not LXLH.find(LXLH.hero(), "Base.PetrolCan")]=],
    },
    {
        id = "bidon_de_cualquiera",
        group = "bidon",
        count = 2,
        find = [=[
p:getInventory():getItemFromTypeRecurse("Base.PetrolCan")]=],
        repl = [=[
LXLH.find(p, "Base.PetrolCan")]=],
    },
    {
        id = "patio_mira_a_los_dos",
        count = 1,
        find = [=[
        yard(p, dt, now)
]=],
        repl = [=[
        local target = LXLH.prey("yard", function(q)
            local d = dist(q, 1430, 4808)
            return floorOf(q) == 0 and d < 34 and (inYard(q) and 0 or 100) + d or nil
        end)
        LXLH.as(target:getPlayerNum(), yard, target, dt, now)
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
        id = "tecla_sin_doble_parentesis",
        count = "*",
        find = [=[
"[" .. S.keyName(Keyboard.KEY_F) .. "] "]=],
        repl = [=[
LXLH.key(S.keyName(Keyboard.KEY_F))]=],
    },
    {
        id = "un_solo_reloj",
        count = "*",
        find = [=[
Events.OnTick.Add(function()]=],
        repl = [=[
LXLH.tick("LH1993_Ways", function()]=],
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
})
