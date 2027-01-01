--[[
    LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL - opciones (Menu principal -> Opciones -> MODS).
    El modo liviano, las escenas a pantalla completa y cuantos zombis y soldados. Las imagenes y los modelos que ya estan en la placa no cambian hasta cerrar el juego.
]]

require "LXLH_Core"

if not PZAPI or not PZAPI.ModOptions then return end

local opts = PZAPI.ModOptions:create("LXLastHospital", getText("UI_LXLH_name"))
opts:addDescription(getText("UI_LXLH_desc"))
local lite = opts:addTickBox("lite", getText("UI_LXLH_lite"), true, getText("UI_LXLH_lite_tip"))
local whole = opts:addTickBox("whole", getText("UI_LXLH_whole"), true, getText("UI_LXLH_whole_tip"))
local fewer = opts:addTickBox("fewer", getText("UI_LXLH_fewer"), true, getText("UI_LXLH_fewer_tip"))

opts.apply = function()
    LXLH.lite = lite:getValue() == true
    LXLH.fewer = fewer:getValue() == true
    LXLH.whole = whole:getValue() == true
    if lxlh_shrink then lxlh_shrink(LXLH.lite) end
end

-- PZAPI no llama apply() al cargar.
Events.OnMainMenuEnter.Add(function() opts:apply() end)
Events.OnGameStart.Add(function() opts:apply() end)
