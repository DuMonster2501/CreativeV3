-----------------------------------------------------------------------------------------------------------------------------------------
-- VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CONNECTION
-----------------------------------------------------------------------------------------------------------------------------------------
cRP = {}
Tunnel.bindInterface("dynamic",cRP)
vSERVER = Tunnel.getInterface("dynamic")
vPLAYER = Tunnel.getInterface("player")
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADFOCUS
-----------------------------------------------------------------------------------------------------------------------------------------
Citizen.CreateThread(function()
	SetNuiFocus(false,false)
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- TABLET
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("playermenu",function(source,args)
	local menu, submenu = vSERVER.getInfoMenu()
	if menu and submenu then
		SetNuiFocus(true,true)
		for k,v in pairs(menu) do
			if menu then
				SendNUIMessage({ addmenu = true, menuid = v.menuid, title = v.title, description = v.description })
			end
		end
		for k,v in pairs(submenu) do
			if submenu then
				SendNUIMessage({ addbutton = true, id = v.menuid, title = v.title, description = v.description, trigger = v.trigger, par = v.par, server = v.server })
			end
		end
	end
end)

RegisterNUICallback("clicked",function(data)
	if data then
		if data.trigger == "cVeiculo" and data.param == "coVeiculo" then
			ExecuteCommand('cv')
		elseif data.trigger == "rVeiculo" and data.param == "reVeiculo" then
			ExecuteCommand('rv')
		elseif data.trigger == "checkTrunkin" and data.param == "CTrunkin" then
			ExecuteCommand('checktrunkin')
		elseif data.trigger == "gROUPAS" and data.param == "gaROUPAS" then
			ExecuteCommand('outfit save')
		elseif data.trigger == "vROUPAS" and data.param == "veROUPAS" then
			ExecuteCommand('outfit')
		elseif data.trigger == "gPREMIUM" and data.param == "gaPREMIUM" then
			ExecuteCommand('premiumfit save')
		elseif data.trigger == "vPREMIUM" and data.param == "vePREMIUM" then
			ExecuteCommand('premiumfit')
		elseif data.trigger == "entPROPERTY" and data.param == "exiPROPERTY" then
			ExecuteCommand('enter')
		elseif data.trigger == "locPROPERTY" and data.param == "unlPROPERTY" then
			ExecuteCommand('trancar')
		elseif data.trigger == "buyPROPERTY" and data.param == "selPROPERTY" then
			ExecuteCommand('enter')
		elseif data.trigger == "houPROPERTY" and data.param == "infPROPERTY" then
			ExecuteCommand('casa')
		elseif data.trigger == "lisPROPERTY" and data.param == "twPROPERTY" then
			ExecuteCommand('casas')
		elseif data.trigger == "jogador" and data.param == "info" then
			vSERVER.getInfoPlayer()
		elseif data.trigger == "Procurado" and data.param == "timeProcurado" then
			ExecuteCommand('procurado')
		elseif data.trigger == "listDismantle" and data.param == "Dismantle" then
			ExecuteCommand('lRdismantle')
		elseif data.trigger == "Repouso" and data.param == "timeRepouso" then
			ExecuteCommand('repouso')
		elseif data.trigger == "towOUTROS" and data.param == "mecOUTROS" then
			ExecuteCommand('tow')
		end  
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- TABLET
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterKeyMapping("playermenu","Abrir Menu-Player","keyboard","f9")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CLOSESYSTEM
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("close",function(data)
	SetNuiFocus(false,false)
	SendNUIMessage({ addmenu = false, addbutton = false, id = false  })      
end)