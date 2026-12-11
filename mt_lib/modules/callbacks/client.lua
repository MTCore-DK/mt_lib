mt.lib = mt.lib or {}

local pending = {}
local callbackId = 0

RegisterNetEvent('mt_lib:cb:res', function(id, data)
    local callback = pending[id]
    if not callback then
        return
    end
    callback:resolve(data)
    pending[id] = nil
end)

local function generateCallbackId()
    callbackId = callbackId + 1
    if callbackId > 999999 then callbackId = 1 end
    while pending[callbackId] do
        callbackId = callbackId + 1
        if callbackId > 999999 then callbackId = 1 end
    end
    return callbackId
end

function mt.lib.callback(name, ...)
    if type(name) ~= 'string' then
        error('mt.lib.callback: callback name must be a string')
    end
    local id = generateCallbackId()
    local p = promise.new()
    pending[id] = p
    TriggerServerEvent('mt_lib:cb:req', name, id, ...)

    local timeout = tonumber(mt.config and mt.config.callbacks and mt.config.callbacks.timeout) or 10000
    timeout = math.max(timeout, 100)
    Citizen.SetTimeout(
        timeout,
        function()
            if pending[id] then
                pending[id]:resolve(nil)
                pending[id] = nil
            end
        end
    )
    local result = Citizen.Await(p)
    pending[id] = nil
    return result
end

exports('callback', mt.lib.callback)
