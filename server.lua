



--=====================================================================
-- Utilitaire externe : déclencher le hard lock à la demande
--   Exemple: hardLock("reason")
--=====================================================================

--=====================================================================
-- ESX callback: nv_hud:getUniqueId
-- Retourne un identifiant unique du joueur (getUniqueID() si dispo,
-- sinon getIdentifier() si dispo, sinon ESXPlayer.identifier)
--=====================================================================
local ESX = exports.es_extended:getSharedObject()

ESX.RegisterServerCallback("nv_hud:getUniqueId", function(src, cb)
  local xPlayer = ESX.GetPlayerFromId(src)
  if not xPlayer then
    cb(nil)
    return
  end

  local uid
  if xPlayer.getUniqueID then
    uid = xPlayer.getUniqueID()
  end
  if not uid or uid == "" then
    if xPlayer.getIdentifier then
      uid = xPlayer.getIdentifier()
    else
      uid = xPlayer.identifier
    end
  end

  cb(uid)
end)
