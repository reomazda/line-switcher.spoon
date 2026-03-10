local config = require("line-switcher.config")
local core = require("line-switcher.core")
local search = {}

search.hotkey = nil

function search.init()
    local mods = config.searchHotkey.mods
    local key = config.searchHotkey.key
    search.hotkey = hs.hotkey.bind(mods, key, function()
        core.focusLINESearch()
    end)
end

function search.cleanup()
    if search.hotkey then
        search.hotkey:delete()
        search.hotkey = nil
    end
end

return search
