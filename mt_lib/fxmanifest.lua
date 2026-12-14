fx_version 'cerulean'
game 'gta5'

name 'mt_lib'
author 'MT Core'
description 'Modern shared utility library for FiveM'
version '2.1.0'

lua54 'yes'

-- =========================================================
-- NUI
-- =========================================================

ui_page 'web/index.html'

files {
    'web/index.html',
    'web/style.css',
    'web/script.js',
    'locales/*.json'
}


-- =========================================================
-- SHARED
-- =========================================================

shared_scripts {
    'config.lua',
    'init.lua',

    -- State
    'modules/state/shared.lua',

    -- Locale
    'modules/locale/shared.lua',

    -- Framework
    'modules/framework/shared.lua',

    -- General utilities
    'modules/utils/table.lua',
    'modules/utils/string.lua'
}


-- =========================================================
-- CLIENT
-- =========================================================

client_scripts {
    -- UI
    'modules/ui/notify.lua',
    'modules/ui/progress.lua',
    'modules/ui/input.lua',
    'modules/ui/menu.lua',

    -- Compatibility
    'modules/ox_compat/client.lua',

    -- Callbacks
    'modules/callbacks/client.lua',

    -- Player
    'modules/player/client.lua',

    -- Vehicles and weapons
    'modules/vehicles/client.lua',
    'modules/weapons/client.lua',

    -- Zones
    'modules/zones/client.lua',

    -- Target
    'modules/target/client.lua'
}


-- =========================================================
-- SERVER
-- =========================================================

server_scripts {
    -- Callbacks
    'modules/callbacks/server.lua',

    -- Player
    'modules/player/server.lua',

    -- Permissions
    'modules/permissions/server.lua',

    -- Inventory
    'modules/inventory/server.lua',

    -- Commands and server vehicle helpers
    'modules/commands/server.lua',
    'modules/vehicles/server.lua',

    -- Version
    'modules/version/server.lua'
}
