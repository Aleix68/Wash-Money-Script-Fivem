local Framework = nil
local Inventory = nil

CreateThread(function()
    if GetResourceState('es_extended') == 'started' then
        Framework = 'ESX'
        ESX = exports['es_extended']:getSharedObject()
    elseif GetResourceState('qb-core') == 'started' then
        Framework = 'QBCore'
        QBCore = exports['qb-core']:GetCoreObject()
    end

    if GetResourceState('ox_inventory') == 'started' then
        Inventory = 'OX'
    else
        Inventory = 'FRAMEWORK'
    end
end)

local function GetIdentifier(src)
    if Framework == 'ESX' then
        return ESX.GetPlayerFromId(src).identifier
    elseif Framework == 'QBCore' then
        return QBCore.Functions.GetPlayer(src).PlayerData.license
    end
end

local function LoadXP(identifier, cb)
    MySQL.scalar('SELECT xp FROM go_lavado_xp WHERE identifier = ?', {identifier}, function(xp)
        if not xp then
            MySQL.insert('INSERT INTO go_lavado_xp (identifier, xp) VALUES (?, ?)', {identifier, 0})
            cb(0)
        else
            cb(xp)
        end
    end)
end

local function SaveXP(identifier, xp)
    MySQL.update('UPDATE go_lavado_xp SET xp = ? WHERE identifier = ?', {xp, identifier})
end

local function GetPlayer(src)
    if Framework == 'ESX' then return ESX.GetPlayerFromId(src) end
    if Framework == 'QBCore' then return QBCore.Functions.GetPlayer(src) end
end

local function GetBlackMoney(xPlayer)
    if Inventory == 'OX' then
        return exports.ox_inventory:GetItem(xPlayer.source, 'black_money', false, true) or 0
    end
    if Framework == 'ESX' then return xPlayer.getAccount('black_money').money end
    if Framework == 'QBCore' then return xPlayer.PlayerData.money['black'] or 0 end
end

local function RemoveBlackMoney(xPlayer, amount)
    if Inventory == 'OX' then
        return exports.ox_inventory:RemoveItem(xPlayer.source, 'black_money', amount)
    end
    if Framework == 'ESX' then return xPlayer.removeAccountMoney('black_money', amount) end
    if Framework == 'QBCore' then return xPlayer.Functions.RemoveMoney('black', amount) end
end

local function AddCleanMoney(xPlayer, amount)
    if Inventory == 'OX' then
        return exports.ox_inventory:AddItem(xPlayer.source, 'money', amount)
    end
    if Framework == 'ESX' then return xPlayer.addMoney(amount) end
    if Framework == 'QBCore' then return QBCore.Functions.AddMoney('cash', amount) end
end

local function getLevel(xp)
    local level = math.floor(xp / Config.XPPerLevel) + 1
    return math.min(level, 5)
end

RegisterNetEvent('go_lavado:requestXP', function()
    local src = source
    local identifier = GetIdentifier(src)

    LoadXP(identifier, function(xp)
        local level = getLevel(xp)
        local nextXP = Config.XPPerLevel * level
        local progress = math.floor((xp / nextXP) * 100)

        if progress > 100 then progress = 100 end

        TriggerClientEvent('go_lavado:sendXP', src, {
            xp = xp,
            level = level,
            nextXP = nextXP,
            progress = progress
        })
    end)
end)

RegisterNetEvent("go_lavado:checkMoney", function(cantidad)
    local src = source
    local xPlayer = GetPlayer(src)
    if not xPlayer then return end

    local black = GetBlackMoney(xPlayer)

    if black < cantidad then
        TriggerClientEvent("go_lavado:notEnoughMoney", src)
    else
        TriggerClientEvent("go_lavado:canWash", src, cantidad)
    end
end)

RegisterNetEvent('go_lavado:lavar', function(cantidad)
    local src = source
    local xPlayer = GetPlayer(src)
    if not xPlayer then return end

    if cantidad < 2500 or cantidad > 100000 then
        print(("Jugador %s intentó lavar una cantidad inválida: %s"):format(src, cantidad))
        return
    end

    local identifier = GetIdentifier(src)

    LoadXP(identifier, function(xp)
        local black = GetBlackMoney(xPlayer)

        if black < cantidad then
            TriggerClientEvent("go_lavado:notEnoughMoney", src)
            return
        end

        local level = getLevel(xp)
        local fee = Config.Levels[level]
        local limpio = math.floor(cantidad * (1 - fee))

        RemoveBlackMoney(xPlayer, cantidad)
        AddCleanMoney(xPlayer, limpio)

        local newXP = xp + cantidad

        local maxXP = Config.XPPerLevel * 5
        if newXP > maxXP then newXP = maxXP end

        SaveXP(identifier, newXP)
    end)
end)
