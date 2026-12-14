mt = mt or {}
mt.lib = mt.lib or {}

function mt.lib.trim(value)
    if type(value) ~= 'string' then
        return nil
    end

    return value:match('^%s*(.-)%s*$')
end

function mt.lib.startsWith(value, prefix)
    if type(value) ~= 'string' or type(prefix) ~= 'string' then
        return false
    end

    return value:sub(1, #prefix) == prefix
end

function mt.lib.endsWith(value, suffix)
    if type(value) ~= 'string' or type(suffix) ~= 'string' then
        return false
    end

    if suffix == '' then
        return true
    end

    return value:sub(-#suffix) == suffix
end

exports('trim', mt.lib.trim)
exports('startsWith', mt.lib.startsWith)
exports('endsWith', mt.lib.endsWith)
