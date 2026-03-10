local config = require("line-switcher.config")
local core = require("line-switcher.core")
local pinned = {}

pinned.hotkeys = {}

function pinned.init()
    for i = 1, 9 do
        local name = config.pinnedContacts[i]
        if name then
            pinned.hotkeys[i] = hs.hotkey.bind(config.pinnedMods, tostring(i), function()
                core.openChat(name)
            end)
        end
    end
end

function pinned.cleanup()
    for _, hk in pairs(pinned.hotkeys) do
        hk:delete()
    end
    pinned.hotkeys = {}
end

return pinned
