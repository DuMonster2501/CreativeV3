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
vSKINSHOP = Tunnel.getInterface("skinshop")

-----------------------------------------------------------------------------------------------------------------------------------------
-- MENUS
-----------------------------------------------------------------------------------------------------------------------------------------
local menus = {
	["jogador"] = {
		config = {
			["menuid"] = 1,
			["title"] = "Jogador",
			["description"] = "Pessoas mais próximas de você."
		},
	},
	["roupas"] = {
		config = {
			["menuid"] = 2,
			["title"] = "Roupas",
			["description"] = "Mudanças de roupas rápidas."
		},
	},
	["proupas"] = {
		config = {
			["menuid"] = 3,
			["title"] = "Roupas Premium",
			["description"] = "Mudanças de roupas Premium."
		},
	},
	["property"] = {
		config = {
			["menuid"] = 4,
			["title"] = "Propriedades",
			["description"] = "Todas as funções das Propriedades."
		},
	},
	["outros"] = {
		config = {
			["menuid"] = 5,
			["title"] = "Outros",
			["description"] = "Todas as funções do personagem."
		},
	}
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- SUBMENUS
-----------------------------------------------------------------------------------------------------------------------------------------
local submenus = {
-----------------------------------------------------------------------------------------------------------------------------------------
-- JOGADOR
-----------------------------------------------------------------------------------------------------------------------------------------
	["jogador1"] = {
		config = {
			["menuid"] = 1,
			["title"] = "Colocar no Veiculo",
			["description"] = "Colocar no veiculo mais próximo.",
			["trigger"] = "cVeiculo",
			["par"] = "coVeiculo",
			["server"] = "server"
		},
	},

	["jogador2"] = {
		config = {
			["menuid"] = 1,
			["title"] = "Remover do Veiculo",
			["description"] = "remover do veiculo mais próximo.",
			["trigger"] = "rVeiculo",
			["par"] = "reVeiculo",
			["server"] = "server"
		},
	},

	["jogador3"] = {
		config = {
			["menuid"] = 1,
			["title"] = "Checar Portas-Malas",
			["description"] = "Veridicar pessoas dentro do mesmo.",
			["trigger"] = "checkTrunkin",
			["par"] = "CTrunkin",
			["server"] = "server"
		},
	},
-----------------------------------------------------------------------------------------------------------------------------------------
-- ROUPAS
-----------------------------------------------------------------------------------------------------------------------------------------
	["roupas1"] = {
		config = {
			["menuid"] = 2,
			["title"] = "Aplicar",
			["description"] = "Vestir as roupas salvas.",
			["trigger"] = "vROUPAS",
			["par"] = "veROUPAS",
			["server"] = "server"
		},
	},

	["roupas2"] = {
		config = {
			["menuid"] = 2,
			["title"] = "Salvar",
			["description"] = "Guarda as roupas do corpo.",
			["trigger"] = "gROUPAS",
			["par"] = "gaROUPAS",
			["server"] = "server"
		},
	},
-----------------------------------------------------------------------------------------------------------------------------------------
-- PREMIUMFIT
-----------------------------------------------------------------------------------------------------------------------------------------
	["proupas1"] = {
		config = {
			["menuid"] = 3,
			["title"] = "Aplicar",
			["description"] = "Vestir as roupas salvas.",
			["trigger"] = "vPREMIUM",
			["par"] = "vePREMIUM",
			["server"] = "server"
		},
	},

	["proupas2"] = {
		config = {
			["menuid"] = 3,
			["title"] = "Salvar",
			["description"] = "Guarda as roupas do corpo.",
			["trigger"] = "gPREMIUM",
			["par"] = "gaPREMIUM",
			["server"] = "server"
		},
	},
-----------------------------------------------------------------------------------------------------------------------------------------
-- PROPRIEDADES
-----------------------------------------------------------------------------------------------------------------------------------------
	["property1"] = {
		config = {
			["menuid"] = 4,
			["title"] = "Entrar",
			["description"] = "Entrar na propriedade.",
			["trigger"] = "entPROPERTY",
			["par"] = "exiPROPERTY",
			["server"] = "server"
		},
	},

	["property2"] = {
		config = {
			["menuid"] = 4,
			["title"] = "Trancar",
			["description"] = "Trancar a propriedade.",
			["trigger"] = "locPROPERTY",
			["par"] = "unlPROPERTY",
			["server"] = "server"
		},
	},

	["property3"] = {
		config = {
			["menuid"] = 4,
			["title"] = "Comprar",
			["description"] = "Compra a Propriedade da sua frente.",
			["trigger"] = "buyPROPERTY",
			["par"] = "selPROPERTY",
			["server"] = "server"
		},
	},

	["property4"] = {
		config = {
			["menuid"] = 4,
			["title"] = "Info",
			["description"] = "Informa as Propriedades em seu nome.",
			["trigger"] = "houPROPERTY",
			["par"] = "infPROPERTY",
			["server"] = "server"
		},
	},

	["property5"] = {
		config = {
			["menuid"] = 4,
			["title"] = "Propriedades",
			["description"] = "Ativa/Desativa as propriedades no mapa.",
			["trigger"] = "lisPROPERTY",
			["par"] = "twPROPERTY",
			["server"] = "server"
		},
	},
-----------------------------------------------------------------------------------------------------------------------------------------
-- Outros
-----------------------------------------------------------------------------------------------------------------------------------------
	["outros1"] = {
		config = {
			["menuid"] = 5,
			["title"] = "Informações",
			["description"] = "Todas as informações da sua identidade.",
			["trigger"] = "jogador",
			["par"] = "info",
			["server"] = "server"
		},
	},

	["outros2"] = {
		config = {
			["menuid"] = 5,
			["title"] = "Procurado",
			["description"] = "verificar seu tempo de procurado.",
			["trigger"] = "Procurado",
			["par"] = "timeProcurado",
			["server"] = "server"
		},
	},

	["outros3"] = {
		config = {
			["menuid"] = 5,
			["title"] = "Repouso",
			["description"] = "verificar seu tempo de repouso.",
			["trigger"] = "Repouso",
			["par"] = "timeRepouso",
			["server"] = "server"
		},
	},

	
	["outros4"] = {
		config = {
			["menuid"] = 5,
			["title"] = "Desmanche",
			["description"] = "Listagem dos Veículos.",
			["trigger"] = "listDismantle",
			["par"] = "Dismantle",
			["server"] = "server"
		},
	},


	["outros5"] = {
		config = {
			["menuid"] = 5,
			["title"] = "Rebocar",
			["description"] = "Colocar o veiculo na prancha do reboque.",
			["trigger"] = "towOUTROS",
			["par"] = "mecOUTROS",
			["server"] = "server"
		},
	}
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- FUNÇÃO ENVIAR DATA MENU
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.getInfoMenu()
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		local menuinfo = {}
		for k,v in pairs(menus) do
			table.insert(menuinfo,{ menuid = menus[k].config.menuid, title = menus[k].config.title, description = menus[k].config.description })
		end
		local menuinfo2 = {}
		for k,v in pairs(submenus) do
			table.insert(menuinfo2,{ menuid = submenus[k].config.menuid, title = submenus[k].config.title, description = submenus[k].config.description, trigger = submenus[k].config.trigger, par = submenus[k].config.par, server = submenus[k].config.server })
		end
		return menuinfo, menuinfo2
	end
end

-----------------------------------------------------------------------------------------------------------------------------------------
-- FUNÇÃO EXIBIR INFO JOGADOR
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.getInfoPlayer()
	local source = source
	local user_id = vRP.getUserId(source)
	local identity = vRP.getUserIdentity(user_id)
	local coins = vRP.getGmsId(user_id)
	local premium = vRP.getPremium(user_id)
	if premium then
		premium = "Sim"
	else
		premium = "Não"
	end
		local garageMax = 2
	if user_id then
		TriggerClientEvent("Notify",source,"default","<b>Passaporte:</b> "..identity.id.."<br><b>Nome:</b> "..identity.name.." "..identity.name2.."<br><b>Maximo de Veiculos:</b> "..garageMax.."<br><b>Maximo de Propriedades:</b> "..identity.garage.."<br><b>Premium:</b> "..premium.."<br>",10000)
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHECK RETURN
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.checkReturn()
	return vRP.wantedReturn(user_id)
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHECK REPOUSO
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.checkRepouse()
	return vRP.reposeReturn(user_id)
end