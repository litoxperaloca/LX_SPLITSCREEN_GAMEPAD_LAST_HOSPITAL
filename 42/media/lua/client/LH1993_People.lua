-- LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL: lee el ORIGINAL de Last Hospital instalado
-- (media/lua/client/LH1993_People.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lasthospital_split.py: no editar a mano.
require "LXLH_Core"

return LXLH.LoadPatched("media/lua/client/LH1993_People.lua", {
    {
        id = "ocultar_en_las_dos_vistas",
        group = "alfa",
        count = 1,
        find = [=[
    pcall(function() p:setAlphaAndTarget(0, on and 0.0 or 1.0) end)
]=],
        repl = [=[
    pcall(function() LXLH.alpha(p, on and 0.0 or 1.0) end)
]=],
    },
    {
        id = "oculto_sigue_oculto",
        group = "alfa",
        count = 1,
        find = [=[
    pcall(function() p:setAlphaAndTarget(0, P.hidden and 0.0 or 1.0) end)
    for _, npc in ipairs(P.list) do pcall(function() npc:setAlphaAndTarget(0, 1.0) end) end
]=],
        repl = [=[
    pcall(function() if P.hidden then LXLH.alpha(p, 0.0) else p:setAlphaAndTarget(0, 1.0) end end)
    for _, npc in ipairs(P.list) do pcall(function() LXLH.alpha(npc, 1.0) end) end
]=],
    },
    {
        id = "dibujar_para_quien_mira",
        group = "vista",
        count = 1,
        find = [=[
    Events.RenderOpaqueObjectsInWorld.Add(function(i)
        for _, npc in ipairs(P.list) do
]=],
        repl = [=[
    Events.RenderOpaqueObjectsInWorld.Add(function(i)
        if #P.list == 0 then return end
        LXLH.as(i, function()
        for _, npc in ipairs(P.list) do
]=],
    },
    {
        id = "dibujar_para_quien_mira_fin",
        group = "vista",
        count = 1,
        find = [=[
            if not ok and not told then told = true; print("LH1993: a person is not drawn: " .. tostring(err)) end
        end
    end)
]=],
        repl = [=[
            if not ok and not told then told = true; print("LH1993: a person is not drawn: " .. tostring(err)) end
        end
        end)
    end)
]=],
    },
    {
        id = "detras_de_la_pared_de_cada_uno",
        group = "vista",
        count = 1,
        find = [=[
                if P.all[npc] and P.all[npc].unseen or upstairs(]=],
        repl = [=[
                if P.all[npc] and P.all[npc].unseen and not (LXLH.two() and g and g:isCanSee(i)) or upstairs(]=],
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
        id = "protagonista_por_numero",
        count = "*",
        find = [=[
getSpecificPlayer(0)]=],
        repl = [=[
LXLH.hero()]=],
    },
    {
        id = "un_solo_reloj",
        count = "*",
        find = [=[
Events.OnTick.Add(function()]=],
        repl = [=[
LXLH.tick("LH1993_People", function()]=],
    },
})
