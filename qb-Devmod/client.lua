local devmod = false

local function ApplyDevmod(state)
    devmod = state

    local ped = PlayerPedId()

    SetEntityInvincible(ped, state)
    SetPlayerInvincible(PlayerId(), state)
    SetEntityCanBeDamaged(ped, not state)
    SetPedCanRagdoll(ped, not state)

    if state then
        SetEntityHealth(ped, GetEntityMaxHealth(ped))
    end
end

RegisterNetEvent('devmod:client:setState', function(state)
    ApplyDevmod(state)
end)

CreateThread(function()
    Wait(1500)
    TriggerServerEvent('devmod:server:sync')
end)

RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    Wait(1000)
    TriggerServerEvent('devmod:server:sync')
end)

CreateThread(function()
    while true do
        if devmod then
            local ped = PlayerPedId()

            SetEntityInvincible(ped, true)
            SetPlayerInvincible(PlayerId(), true)
            SetEntityCanBeDamaged(ped, false)
            SetPedCanRagdoll(ped, false)

            local maxHealth = GetEntityMaxHealth(ped)
            if GetEntityHealth(ped) < maxHealth then
                SetEntityHealth(ped, maxHealth)
            end

            Wait(500)
        else
            Wait(1500)
        end
    end
end)

AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() then
        ApplyDevmod(false)
    end
end)