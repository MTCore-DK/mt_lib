# ✦ mt_lib

**A clean, framework-aware utility library for FiveM.**
Small Lua APIs, useful client/server helpers, and a polished NUI — with notifications built to feel like part of your server, not an afterthought.

![FiveM](https://img.shields.io/badge/FiveM-resource-5865F2?style=flat-square)
![Lua 5.4](https://img.shields.io/badge/Lua-5.4-2C2D72?style=flat-square)
![Version](https://img.shields.io/badge/version-2.1.0-22C55E?style=flat-square)

## What’s inside

| Module | What it does |
| --- | --- |
| **Notifications** | Four notification types, custom icons, six screen positions, hover-to-pause timers, and a configurable visible limit |
| **Progress UI** | Animated progress ring with label, icon, duration, and status color |
| **Input dialogs** | NUI form dialogs with submit and cancel results |
| **Menus** | Register, show, and remove menus with selection and close callbacks |
| **Callbacks** | Promise-based client-to-server requests and server callback registration |
| **OX compatibility** | Optional fallback bridge for `ox_lib` notification, progress, and input APIs |
| **Framework bridge** | Detects ESX, QBCore, vRP, or standalone |
| **Player helpers** | Common client and server player/entity information |
| **Vehicle helpers** | Vehicle details, nearest-vehicle lookup, and server network-ID lookup |
| **Weapon helpers** | Read current weapon, check ownership, and give or remove weapons on the client |
| **Commands** | Register server commands with optional ACE checks and console control |
| **Utilities** | Table copy/search/count and string trimming/prefix/suffix helpers |
| **Inventory bridge** | Item operations for ESX and QBCore |
| **Zones & targets** | Lightweight client-side proximity zones and entity interactions |
| **State & locale** | Global state helpers and bundled locales |
| **Permissions** | ACE permission checks |
| **Version check** | Optional GitHub update check on server start and at a configured interval |

## Install

1. Put the resource folder in your server’s `resources` directory.
2. Start it before resources that use it:

```cfg
ensure mt_lib
ensure my_resource
```

3. Configure the resource in [`mt_lib/config.lua`](./mt_lib/config.lua).

The public resource name must be `mt_lib` when you call it through `exports.mt_lib`.

## Troubleshooting missing script warnings

The current resource includes:

- `mt_lib/modules/ox_compat/client.lua`
- `mt_lib/modules/version/server.lua`

If your server still reports that either file is missing, the server is loading an older copy or a stale resource folder. Replace the old folder with the latest `mt_lib` release and restart the server. Do not copy only `fxmanifest.lua`; it must match the complete resource directory.

## Notifications

Call the notification API from a **client** script:

```lua
mt.lib.notify({
    title = 'Vehicle secured',
    description = 'Your vehicle is now locked.',
    type = 'success',
    duration = 4500,
    icon = '🔒',
    position = 'top-right'
})
```

Supported `type` values: `success`, `error`, `warning`, `info`. Unknown types fall back to `info`. Notifications can be placed at `top-right`, `top-left`, `top-center`, `bottom-right`, `bottom-left`, or `bottom-center`.

### Use from another resource

```lua
exports.mt_lib:notify({
    title = 'Payment received',
    description = '$250 was added to your account.',
    type = 'success'
})
```

### Notification defaults

Set defaults in `mt_lib/config.lua`; per-notification `duration` and `position` override the configured defaults.

```lua
mt.config.notifications = {
    duration = 5000,
    maxVisible = 5,
    position = 'top-right'
}
```

## OX compatibility

The client compatibility module exposes mt_lib fallbacks for common `ox_lib`-style calls:

```lua
exports.mt_lib:oxNotify({
    title = 'Character saved',
    description = 'Your character was updated.',
    type = 'success'
})

local completed = exports.mt_lib:oxProgressBar({
    duration = 3000,
    label = 'Saving character'
})

local result = exports.mt_lib:oxInputDialog('Character details', {
    { type = 'input', label = 'First name', required = true }
})
```

If `ox_lib` is running, these helpers prefer the matching `ox_lib` export. Otherwise, they fall back to mt_lib’s native UI.

## UI APIs

### Progress

```lua
local completed = mt.lib.progress({
    label = 'Repairing vehicle…',
    duration = 5000,
    icon = '🔧',
    color = 'success'
})

if completed then
    print('Progress finished')
end
```

Progress colors: `primary`, `success`, `error`, `warning`, `info`. `mt.lib.cancelProgress()` hides the current indicator.

### Input dialog

```lua
local result = mt.lib.inputDialog('Character details', {
    { type = 'input', label = 'First name', required = true },
    { type = 'input', label = 'Last name', required = true },
    { type = 'number', label = 'Age', required = true }
})

if result then
    print(json.encode(result))
end
```

The result is `nil` if the dialog is cancelled.

### Menus

```lua
mt.lib.registerMenu('player-actions', {
    title = 'Player actions',
    items = {
        {
            label = 'Check ID',
            description = 'Show your player ID',
            icon = '🪪',
            value = 'check-id'
        }
    },
    onSelect = function(value, item)
        print(('Selected: %s'):format(value))
    end,
    onClose = function()
        print('Menu closed')
    end
})

mt.lib.showMenu('player-actions')
```

Use `mt.lib.hideMenu()` to close the active menu and `mt.lib.unregisterMenu(id)` to remove a registered menu.

## Client and server callbacks

Register callbacks on the server:

```lua
mt.lib.registerCallback('getPlayerName', function(source)
    return GetPlayerName(source)
end)
```

Call it from the client:

```lua
local playerName = mt.lib.callback('getPlayerName')
```

## Other helpers

All helpers are available through `mt.lib` in their respective client or server context and as resource exports.

| Area | Available helpers |
| --- | --- |
| Framework | `getFramework`, `getFrameworkCore`, `isFramework`, `isFrameworkReady` |
| Client player | `getPed`, `getPlayerId`, `getServerId`, `getPlayerName`, `getCoords`, `getHeading`, `getVehicle`, `isInVehicle`, `getHealth`, `getArmour`, `getCurrentWeapon` |
| Server player | `getPlayer`, `getPlayerName`, `getIdentifiers`, `getIdentifier`, `isPlayerOnline`, `getPlayers` |
| Vehicles (client) | `getVehicleDetails`, `getVehiclePlate`, `getClosestVehicle`, `isVehicleDriver` |
| Vehicles (server) | `getVehicleFromNetId`, `getVehicleDetailsFromNetId` |
| Weapons (client) | `getWeaponInfo`, `hasWeapon`, `giveWeapon`, `removeWeapon` |
| Commands (server) | `registerCommand` |
| Inventory | `addItem`, `removeItem`, `getItem`, `getItemCount`, `hasItem` |
| Zones | `addZone`, `removeZone`, `getZone`, `getZones`, `isInsideZone` |
| Targets | `addTarget`, `removeTarget`, `getTarget`, `getTargets` |
| State | `setState`, `getState`, `hasState`, `removeState`, `getAllState` |
| Permissions | `hasPermission`, `hasAnyPermission`, `hasAllPermissions` |
| Locale | `t`, `hasLocale`, `getLocale`, `getLocales` |
| Version | `checkForUpdate`, `getVersionInfo` |
| Utilities (shared) | `tableContains`, `tableSize`, `deepCopy`, `trim`, `startsWith`, `endsWith` |

### Register a server command

```lua
mt.lib.registerCommand('announce', {
    permission = 'mt.announce',
    allowConsole = true
}, function(source, args, raw)
    local message = table.concat(args, ' ')
    print(('Announcement: %s'):format(message))
end)
```

### Vehicle and weapon helpers

```lua
local vehicle = mt.lib.getVehicleDetails()
local weapon = mt.lib.getWeaponInfo()

local nearbyVehicle, distance = mt.lib.getClosestVehicle(nil, 8.0)
```

Weapon give/remove helpers run on the client ped. Use server-side permission and validation in your own event handlers before asking a client to change their loadout.

## UI & languages

The NUI uses plain HTML, CSS, and JavaScript and does not require a separate build step. Customize its visual styles in [`mt_lib/web/style.css`](./mt_lib/web/style.css).

Choose a bundled locale with `mt.config.locale`. Available locales: `cs`, `da`, `de`, `en`, `es`, `fi`, `fr`, `it`, `nl`, `no`, `pl`, `pt`, `ru`, `sv`, `tr`.

Version checking is controlled by `mt.config.github`:

```lua
mt.config.github = {
    version = 'https://raw.githubusercontent.com/MTCore-DK/mt_lib/main/version.txt',
    repo = 'https://github.com/MTCore-DK/mt_lib',
    enabled = true,
    interval = 60
}
```

## Repository layout

```text
README.md
mt_lib/
├── config.lua
├── fxmanifest.lua
├── init.lua
├── types.lua
├── locales/
├── modules/
│   ├── commands/
│   ├── ox_compat/
│   │   └── client.lua
│   ├── vehicles/
│   ├── weapons/
│   ├── utils/
│   ├── version/
│   │   └── server.lua
│   └── ...
└── web/
    ├── index.html
    ├── script.js
    └── style.css
```

## License

See the repository’s license file for usage and redistribution terms.

## Credits

Made by **MT Core** for the FiveM community.
