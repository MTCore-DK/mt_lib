mt = mt or {}
mt.lib = mt.lib or {}

local function log(message)
    print(('[mt_lib] %s'):format(message))
end

log('Resource loaded')
if mt.config and mt.config.txAdminClean then
    log('txAdmin cleanup enabled')
end

mt.lib.initialized = true
