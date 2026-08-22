local npc

local function L(key)
    local locale = Config.Locales[Config.Locale] or Config.Locales.es
    return locale[key] or Config.Locales.es[key] or key
end

function StartLavado(cantidad)
    lib.requestAnimDict('gestures@m@standing@casual')
    lib.requestAnimDict('mp_common')

    ClearPedTasks(npc)
    TaskPlayAnim(npc, 'gestures@m@standing@casual', 'gesture_hello', 8.0, 8.0, -1, 49, 0, false, false, false)

    local success = lib.progressCircle({
        duration = 5000,
        label = L('washing'),
        position = 'bottom',
        disable = { move = true, car = true, combat = true }
    })

    if not success then
        TaskPlayAnim(npc, 'amb@world_human_leaning@male@wall@back@hands_together@idle_a', 'idle_a', 8.0, 8.0, -1, 1, 0, false, false, false)
        return
    end

    TaskPlayAnim(npc, 'mp_common', 'givetake1_a', 8.0, 8.0, 1500, 49, 0, false, false, false)
    Wait(1500)

    TaskPlayAnim(npc, 'amb@world_human_leaning@male@wall@back@hands_together@idle_a', 'idle_a', 8.0, 8.0, -1, 1, 0, false, false, false)

    TriggerServerEvent('go_lavado:lavar', cantidad)
end

CreateThread(function()
    lib.requestModel(Config.NPC.model)

    npc = CreatePed(0, Config.NPC.model, Config.NPC.coords.x, Config.NPC.coords.y, Config.NPC.coords.z - 1.0, Config.NPC.coords.w, false, true)

    FreezeEntityPosition(npc, true)
    SetEntityInvincible(npc, true)
    SetBlockingOfNonTemporaryEvents(npc, true)

    lib.requestAnimDict('amb@world_human_leaning@male@wall@back@hands_together@idle_a')
    TaskPlayAnim(npc, 'amb@world_human_leaning@male@wall@back@hands_together@idle_a', 'idle_a', 8.0, 8.0, -1, 1, 0, false, false, false)

    exports.ox_target:addLocalEntity(npc, {
        {
            name = 'lavar_dinero',
            icon = 'fa-solid fa-money-bill',
            label = L('targetWash'),
            onSelect = function()
                TriggerServerEvent('go_lavado:requestXP')
                SetNuiFocus(true, true)
            end
        }
    })
end)

RegisterNetEvent('go_lavado:sendXP', function(data)
    SendNUIMessage({
        action = "show",
        level = data.level,
        xp = data.xp,
        nextXP = data.nextXP,
        progress = data.progress,
        locale = Config.Locale,
        translations = Config.Locales[Config.Locale] or Config.Locales.es
    })
end)

RegisterNUICallback("lavar", function(data, cb)
    local cantidad = tonumber(data.cantidad)

    SetNuiFocus(false, false)
    SendNUIMessage({ action = "hide" })

    if not cantidad then return end

    if cantidad < 2500 then
        lib.notify({
            title = L('error'),
            description = L('minimumAmount'),
            type = 'error'
        })
        return
    end

    if cantidad > 100000 then
        lib.notify({
            title = L('error'),
            description = L('maximumAmount'),
            type = 'error'
        })
        return
    end

    TriggerServerEvent("go_lavado:checkMoney", cantidad)

    cb({})
end)

RegisterNUICallback("cerrar", function(_, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({ action = "hide" })
    cb({})
end)

RegisterNetEvent("go_lavado:notEnoughMoney", function()
    lib.notify({
        title = L('error'),
        description = L('notEnoughMoney'),
        type = 'error'
    })
end)

RegisterNetEvent("go_lavado:canWash", function(cantidad)
    StartLavado(cantidad)
end)
