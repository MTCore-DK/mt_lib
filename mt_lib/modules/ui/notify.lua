mt.lib = mt.lib or {}

function mt.lib.notify(data)
    if type(data) ~= 'table' then data = {} end

    local notificationConfig = mt.config and mt.config.notifications or {}
    local duration = tonumber(data.duration) or tonumber(notificationConfig.duration) or 5000
    duration = math.max(math.floor(duration), 500)

    local maxVisible = tonumber(data.maxVisible) or tonumber(notificationConfig.maxVisible) or 5
    maxVisible = math.max(math.floor(maxVisible), 1)

    local position = data.position or notificationConfig.position or 'top-right'
    if not ({
        ['top-right'] = true,
        ['top-left'] = true,
        ['top-center'] = true,
        ['bottom-right'] = true,
        ['bottom-left'] = true,
        ['bottom-center'] = true
    })[position] then
        position = 'top-right'
    end

    SendNUIMessage({
        action = 'notify',
        data = {
            title = data.title or 'Notification',
            description = data.description or data.message or '',
            type = data.type or 'info',
            duration = duration,
            icon = data.icon,
            position = position,
            maxVisible = maxVisible
        }
    })
end

exports('notify', mt.lib.notify)
