mt.lib = mt.lib or {}

local progressActive = false


-- =========================================================
-- PROGRESS
-- =========================================================

function mt.lib.progress(data)

    if progressActive then
        return false
    end

    if type(data) ~= 'table' then
        data = {}
    end


    local config = mt.config and mt.config.progress or {}
    local duration = tonumber(data.duration) or tonumber(config.duration) or 3000
    local icon = data.icon or config.icon or '⏳'
    local color = data.color or config.color or 'primary'

    if duration < 0 then
        duration = 0
    end


    progressActive = true


    SendNUIMessage({
        action = 'progressCircle',

        label = data.label or 'Loading...',

        duration = duration,

        icon = icon,

        color = color
    })


    Wait(duration)


    progressActive = false


    return true
end


-- =========================================================
-- CANCEL PROGRESS
-- =========================================================

function mt.lib.cancelProgress()

    if not progressActive then
        return false
    end


    progressActive = false


    SendNUIMessage({
        action = 'hideProgress'
    })


    return true
end


-- =========================================================
-- EXPORTS
-- =========================================================

exports(
    'progress',
    mt.lib.progress
)

exports(
    'cancelProgress',
    mt.lib.cancelProgress
)
