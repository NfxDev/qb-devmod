local QBCore = exports['qb-core']:GetCoreObject()

local DevmodPlayers = {}

local function SetDevmod(src, state)
    local Player = QBCore.Functions.GetPlayer(src)
    if not Player then return end

    DevmodPlayers[src] = state

    Player.Functions.SetMetaData('hunger', 100)
    Player.Functions.SetMetaData('thirst', 100)

    TriggerClientEvent('devmod:client:setState', src, state)

    if state then
        TriggerClientEvent('QBCore:Notify', src, 'Devmod Enabled', 'success')
    else
        TriggerClientEvent('QBCore:Notify', src, 'Devmod Disabled', 'error')
    end
end

QBCore.Commands.Add('devmod', 'Toggle admin devmod', {}, false, function(source)
    local src = source
    SetDevmod(src, not DevmodPlayers[src])
end, 'admin')

RegisterNetEvent('devmod:server:sync', function()
    local src = source
    TriggerClientEvent('devmod:client:setState', src, DevmodPlayers[src] == true)
end)

CreateThread(function()
    while true do
        Wait(10000)

        for src, enabled in pairs(DevmodPlayers) do
            if enabled then
                local Player = QBCore.Functions.GetPlayer(src)
                if Player then
                    Player.Functions.SetMetaData('hunger', 100)
                    Player.Functions.SetMetaData('thirst', 100)
                else
                    DevmodPlayers[src] = nil
                end
            end
        end
    end
end)

AddEventHandler('playerDropped', function()
    DevmodPlayers[source] = nil
end)

exports('IsDevmod', function(src)
    return DevmodPlayers[src] == true
end)


print('NfxDevmod: Loaded')
print('NfxDevmod: Loaded')
print('NfxDevmod: Loaded')
print('NfxDevmod: Loaded')
print('NfxDevmod: Loaded')
print('NfxDevmod: Loaded')
print('NfxDevmod: Loaded')
print('NfxDevmod: Loaded')
print('NfxDevmod: Loaded')
print('NfxDevmod: Loaded')
print('NfxDevmod: Loaded')
print('NfxDevmod: Loaded')
print('NfxDevmod: Loaded')