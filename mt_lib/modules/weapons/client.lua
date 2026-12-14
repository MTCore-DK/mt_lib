mt = mt or {}
mt.lib = mt.lib or {}

function mt.lib.getWeaponInfo(ped)
    ped = ped or PlayerPedId()
    if not DoesEntityExist(ped) then
        return nil
    end

    local weapon = GetSelectedPedWeapon(ped)
    if not weapon or weapon == GetHashKey('WEAPON_UNARMED') then
        return nil
    end

    local _, ammoInClip = GetAmmoInClip(ped, weapon)
    return {
        hash = weapon,
        name = GetWeaponDisplayNameFromHash(weapon),
        ammo = GetAmmoInPedWeapon(ped, weapon),
        ammoInClip = ammoInClip or 0
    }
end

function mt.lib.hasWeapon(weapon, ped)
    if type(weapon) == 'string' then
        weapon = GetHashKey(weapon)
    end
    if type(weapon) ~= 'number' then
        return false
    end

    ped = ped or PlayerPedId()
    return DoesEntityExist(ped) and HasPedGotWeapon(ped, weapon, false)
end

function mt.lib.giveWeapon(weapon, ammo, equip, ped)
    if type(weapon) == 'string' then
        weapon = GetHashKey(weapon)
    end
    if type(weapon) ~= 'number' or not IsWeaponValid(weapon) then
        return false
    end

    ped = ped or PlayerPedId()
    if not DoesEntityExist(ped) then
        return false
    end

    ammo = math.max(math.floor(tonumber(ammo) or 0), 0)
    GiveWeaponToPed(ped, weapon, ammo, false, equip == true)
    return HasPedGotWeapon(ped, weapon, false)
end

function mt.lib.removeWeapon(weapon, ped)
    if type(weapon) == 'string' then
        weapon = GetHashKey(weapon)
    end
    if type(weapon) ~= 'number' then
        return false
    end

    ped = ped or PlayerPedId()
    if not DoesEntityExist(ped) or not HasPedGotWeapon(ped, weapon, false) then
        return false
    end

    RemoveWeaponFromPed(ped, weapon)
    return not HasPedGotWeapon(ped, weapon, false)
end

exports('getWeaponInfo', mt.lib.getWeaponInfo)
exports('hasWeapon', mt.lib.hasWeapon)
exports('giveWeapon', mt.lib.giveWeapon)
exports('removeWeapon', mt.lib.removeWeapon)
