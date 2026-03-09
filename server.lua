local function sendPresenceUpdate()
    local playerCount = #GetPlayers()
    local maxPlayers = GetConvarInt("sv_maxclients", 64)

    TriggerClientEvent("rpc:updatePresence", -1, playerCount, maxPlayers)
end

local joinLeaveDelay = tonumber(Config.Updates.JoinLeaveDelayMs) or 1000
local resourceStartDelay = tonumber(Config.Updates.ResourceStartDelayMs) or 2000
local periodicInterval = tonumber(Config.Updates.PeriodicIntervalMs) or 30000

AddEventHandler("playerJoining", function()
    Wait(joinLeaveDelay)
    sendPresenceUpdate()
end)

AddEventHandler("playerDropped", function()
    Wait(joinLeaveDelay)
    sendPresenceUpdate()
end)

AddEventHandler("onResourceStart", function(res)
    if res == GetCurrentResourceName() then
        Wait(resourceStartDelay)
        sendPresenceUpdate()
    end
end)

if Config.Updates.PeriodicUpdateEnabled then
    CreateThread(function()
        while true do
            Wait(periodicInterval)
            sendPresenceUpdate()
        end
    end)
end
