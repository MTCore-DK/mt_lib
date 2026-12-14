mt = mt or {}
mt.lib = mt.lib or {}

local registeredCommands = {}

function mt.lib.registerCommand(name, options, handler)
    if type(name) ~= 'string' or name == '' then
        error('mt.lib.registerCommand: name must be a non-empty string')
    end
    if type(options) == 'function' and handler == nil then
        handler = options
        options = {}
    end
    if type(options) ~= 'table' then
        options = {}
    end
    if type(handler) ~= 'function' then
        error(('mt.lib.registerCommand: handler for "%s" must be a function'):format(name))
    end
    if registeredCommands[name] then
        return false
    end

    local permission = options.permission
    if permission ~= nil and (type(permission) ~= 'string' or permission == '') then
        error(('mt.lib.registerCommand: permission for "%s" must be a non-empty string'):format(name))
    end

    registeredCommands[name] = true
    RegisterCommand(name, function(source, args, raw)
        if source == 0 then
            if options.allowConsole == false then
                return
            end
        elseif permission and not IsPlayerAceAllowed(source, permission) then
            return
        end

        handler(source, args, raw)
    end, false)

    return true
end

exports('registerCommand', mt.lib.registerCommand)
