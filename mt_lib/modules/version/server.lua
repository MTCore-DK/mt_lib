mt = mt or {}
mt.lib = mt.lib or {}

mt.version = mt.version or {
    current = nil,
    latest = nil,
    updateAvailable = false,
    checked = false
}

local function trim(value)
    return tostring(value or ''):match('^%s*(.-)%s*$')
end

local function parseVersion(value)
    local normalized = trim(value):lower():gsub('^v', '')
    local parts = {}

    for number in normalized:gmatch('%d+') do
        parts[#parts + 1] = tonumber(number)
    end

    return parts
end

local function compareVersions(current, latest)
    local currentParts = parseVersion(current)
    local latestParts = parseVersion(latest)
    local length = math.max(#currentParts, #latestParts)

    for index = 1, length do
        local currentPart = currentParts[index] or 0
        local latestPart = latestParts[index] or 0

        if latestPart > currentPart then
            return 1
        elseif latestPart < currentPart then
            return -1
        end
    end

    return 0
end

function mt.lib.checkForUpdate()
    local github = mt.config and mt.config.github

    mt.version.current = mt.config and mt.config.version
        or GetResourceMetadata(GetCurrentResourceName(), 'version', 0)

    if not github or github.enabled == false or trim(github.version) == '' then
        mt.version.checked = false
        return mt.version
    end

    mt.version.checked = false

    PerformHttpRequest(github.version, function(statusCode, body)
        if statusCode ~= 200 or type(body) ~= 'string' then
            print('[mt_lib] Version check failed (HTTP ' .. tostring(statusCode) .. ')')
            return
        end

        mt.version.latest = trim(body)
        mt.version.updateAvailable = compareVersions(mt.version.current, mt.version.latest) > 0
        mt.version.checked = true

        if mt.version.updateAvailable then
            print(('[mt_lib] Update available: %s -> %s'):format(mt.version.current, mt.version.latest))
            print('[mt_lib] Download: ' .. (github.repo or 'https://github.com/MTCore-DK/mt_lib'))
        elseif mt.config and mt.config.debug then
            print(('[mt_lib] Version is up to date: %s'):format(mt.version.current))
        end
    end, 'GET')

    return mt.version
end

function mt.lib.getVersionInfo()
    return mt.version
end

exports('checkForUpdate', mt.lib.checkForUpdate)
exports('getVersionInfo', mt.lib.getVersionInfo)

AddEventHandler('onResourceStart', function(resourceName)
    if resourceName ~= GetCurrentResourceName() then
        return
    end

    local github = mt.config and mt.config.github

    if github and github.enabled ~= false then
        SetTimeout(1000, mt.lib.checkForUpdate)

        local interval = tonumber(github.interval)
        if interval and interval > 0 then
            CreateThread(function()
                while true do
                    Wait(interval * 60000)
                    mt.lib.checkForUpdate()
                end
            end)
        end
    end
end)
