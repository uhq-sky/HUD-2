-- =========================================================
-- NV HUD – Client: synchro ID + show/hide HUD (ESX)
-- =========================================================

local ESX = exports.es_extended:getSharedObject()

-- Met à jour l’ID joueur côté NUI en demandant l’ID unique au serveur.
local function updatePlayerId()
    ESX.TriggerServerCallback("nv_hud:getUniqueId", function(uid)
        -- Si le callback ne retourne rien, fallback sur l’ID serveur FiveM
        local finalId = uid or GetPlayerServerId(PlayerId())

        SendNUIMessage({
            type = "updatePlayerId",
            player_id = finalId
        })
    end)
end

-- Petit délai au chargement pour laisser ESX & NUI démarrer
CreateThread(function()
    Wait(2000)
    updatePlayerId()
end)

-- Après un spawn joueur, on réactualise l’ID (petit timeout pour être safe)
AddEventHandler("playerSpawned", function()
    SetTimeout(1000, function()
        updatePlayerId()
    end)
end)

-- Mise à jour périodique (utile si l’UI se relance / reload NUI)
CreateThread(function()
    while true do
        updatePlayerId()
        Wait(10000) -- toutes les 10s
    end
end)

-- =========================================================
-- Contrôle HUD (events + commandes)
-- =========================================================

RegisterNetEvent("hud:hide", function()
    SendNUIMessage({ action = "hideHUD" })
end)

RegisterNetEvent("hud:show", function()
    SendNUIMessage({ action = "showHUD" })
end)

-- Commandes utilitaires (toggle rapide en jeu)
RegisterCommand("hidehud1", function()
    TriggerEvent("hud:hide")
end, false)

RegisterCommand("showhud1", function()
    TriggerEvent("hud:show")
end, false)
