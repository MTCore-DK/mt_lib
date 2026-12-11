mt = mt or {}
mt.lib = mt.lib or {}

local function oxLibAvailable()
    return GetResourceState('ox_lib') == 'started'
end

function mt.lib.isOxCompatAvailable()
    return oxLibAvailable()
end

exports('isOxCompatAvailable', mt.lib.isOxCompatAvailable)

-- Keep ox_lib-style calls working while mt_lib is available.
function mt.lib.oxNotify(data)
    data = type(data) == 'table' and data or {}

    if oxLibAvailable() then
        local ok = pcall(function()
            exports.ox_lib:notify(data)
        end)
        if ok then
            return true
        end
    end

    if mt.lib.notify then
        mt.lib.notify(data)
        return true
    end

    return false
end

function mt.lib.oxProgressBar(data)
    data = type(data) == 'table' and data or {}

    if oxLibAvailable() then
        local ok, result = pcall(function()
            return exports.ox_lib:progressBar(data)
        end)
        if ok then
            return result
        end
    end

    if mt.lib.progress then
        return mt.lib.progress(data)
    end

    return false
end

function mt.lib.oxInputDialog(header, rows)
    if oxLibAvailable() then
        local ok, result = pcall(function()
            return exports.ox_lib:inputDialog(header, rows)
        end)
        if ok then
            return result
        end
    end

    if mt.lib.inputDialog then
        return mt.lib.inputDialog(header, rows)
    end

    return nil
end

exports('oxNotify', mt.lib.oxNotify)
exports('oxProgressBar', mt.lib.oxProgressBar)
exports('oxInputDialog', mt.lib.oxInputDialog)
