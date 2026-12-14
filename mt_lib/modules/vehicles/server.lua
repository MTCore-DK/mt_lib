mt = mt or {}
mt.lib = mt.lib or {}

function mt.lib.getVehicleFromNetId(netId)
    netId = tonumber(netId)
    if not netId or netId <= 0 then
        return nil
    end

    local vehicle = NetworkGetEntityFromNetworkId(netId)
    if vehicle == 0 or not DoesEntityExist(vehicle) or GetEntityType(vehicle) ~= 2 then
        return nil
    end

    return vehicle
end

function mt.lib.getVehicleDetailsFromNetId(netId)
    local vehicle = mt.lib.getVehicleFromNetId(netId)
    if not vehicle then
        return nil
    end

    return {
        entity = vehicle,
        networkId = NetworkGetNetworkIdFromEntity(vehicle),
        model = GetEntityModel(vehicle),
        plate = GetVehicleNumberPlateText(vehicle),
        engineHealth = GetVehicleEngineHealth(vehicle),
        bodyHealth = GetVehicleBodyHealth(vehicle)
    }
end

exports('getVehicleFromNetId', mt.lib.getVehicleFromNetId)
exports('getVehicleDetailsFromNetId', mt.lib.getVehicleDetailsFromNetId)
