mt = mt or {}
mt.lib = mt.lib or {}

function mt.lib.tableContains(values, expected)
    if type(values) ~= 'table' then
        return false
    end

    for _, value in pairs(values) do
        if value == expected then
            return true
        end
    end

    return false
end

function mt.lib.tableSize(values)
    if type(values) ~= 'table' then
        return 0
    end

    local count = 0
    for _ in pairs(values) do
        count = count + 1
    end

    return count
end

function mt.lib.deepCopy(value, seen)
    if type(value) ~= 'table' then
        return value
    end

    seen = seen or {}
    if seen[value] then
        return seen[value]
    end

    local copy = {}
    seen[value] = copy

    for key, entry in pairs(value) do
        copy[mt.lib.deepCopy(key, seen)] = mt.lib.deepCopy(entry, seen)
    end

    local metatable = getmetatable(value)
    if type(metatable) == 'table' then
        setmetatable(copy, metatable)
    end

    return copy
end

exports('tableContains', mt.lib.tableContains)
exports('tableSize', mt.lib.tableSize)
exports('deepCopy', mt.lib.deepCopy)
