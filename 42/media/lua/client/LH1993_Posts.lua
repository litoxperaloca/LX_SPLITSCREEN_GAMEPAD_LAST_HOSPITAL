-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_Posts.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_Posts.lua", {
    {
        id = "guardias_miran_a_los_dos",
        group = "puestos",
        count = 1,
        find = [=[
try("the posts", posts, p, dt, now)]=],
        repl = [=[
local q = LXLH.prey("posts", O.exposed) LXLH.as(q:getPlayerNum(), try, "the posts", posts, q, dt, now)]=],
    },
    {
        id = "guardias_a_quien_ven",
        group = "puestos",
        count = 1,
        find = [=[
local function noPosts() for i = 1, #STAND + #WALK do away(i) end end
]=],
        repl = [=[
local function noPosts() for i = 1, #STAND + #WALK do away(i) end end
function O.exposed(q)                                                            -- el que esta afuera
    local g = q:getCurrentSquare()
    return math.abs(q:getZ()) < 0.5 and g and g:isOutside() and not W.inYard(q) and q:getPlayerNum() or nil
end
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
LXLH.tick("LH1993_Posts", function()]=],
    },
})
