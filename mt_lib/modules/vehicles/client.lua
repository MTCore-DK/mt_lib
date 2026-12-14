mt = mt or {}
mt.lib = mt.lib or {}

local function isVehicle(entity)
    return entity ~= 0 and DoesEntityExist(entity) and IsEntityAVehicle(entity)
end

function mt.lib.getVehicleDetails(vehicle)
    vehicle = vehicle or GetVehiclePedIsIn(PlayerPedId(), false)
    if not isVehicle(vehicle) then
        return nil
    end

    local coords = GetEntityCoords(vehicle)
    return {
        entity = vehicle,
        networkId = NetworkGetNetworkIdFromEntity(vehicle),
        model = GetEntityModel(vehicle),
        displayName = GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)),
        plate = GetVehicleNumberPlateText(vehicle),
        class = GetVehicleClass(vehicle),
        speed = GetEntitySpeed(vehicle),
        engineHealth = GetVehicleEngineHealth(vehicle),
        bodyHealth = GetVehicleBodyHealth(vehicle),
        engineRunning = GetIsVehicleEngineRunning(vehicle),
        coords = coords,
        heading = GetEntityHeading(vehicle)
    }
end

function mt.lib.getVehiclePlate(vehicle)
    vehicle = vehicle or GetVehiclePedIsIn(PlayerPedId(), false)
    if not isVehicle(vehicle) then
        return nil
    end

    return GetVehicleNumberPlateText(vehicle)
end

function mt.lib.getClosestVehicle(coords, radius)
    coords = coords or GetEntityCoords(PlayerPedId())
    radius = tonumber(radius) or 5.0
    if radius <= 0 then
        return nil, nil
    end

    local closest, closestDistance
    for _, vehicle in ipairs(GetGamePool('CVehicle')) do
        if isVehicle(vehicle) then
            local distance = #(coords - GetEntityCoords(vehicle))
            if distance <= radius and (not closestDistance or distance < closestDistance) then
                closest = vehicle
                closestDistance = distance
            end
        end
    end

    return closest, closestDistance
end

function mt.lib.isVehicleDriver(vehicle)
    vehicle = vehicle or GetVehiclePedIsIn(PlayerPedId(), false)
    return isVehicle(vehicle) and GetPedInVehicleSeat(vehicle, -1) == PlayerPedId()
end

exports('getVehicleDetails', mt.lib.getVehicleDetails)
exports('getVehiclePlate', mt.lib.getVehiclePlate)
exports('getClosestVehicle', mt.lib.getClosestVehicle)
exports('isVehicleDriver', mt.lib.isVehicleDriver)
