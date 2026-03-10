local config = require("line-switcher.config")
local core = require("line-switcher.core")
local extras = {}

extras.menubar = nil
extras.badgeTimer = nil
extras.hotkeys = {}

--- Show unread badge count in menu bar
local function updateBadge()
    if not extras.menubar then return end

    local app = hs.application.get("LINE")
    if not app then
        extras.menubar:setTitle("LINE: --")
        return
    end

    local output, ok = hs.execute('lsappinfo info -only StatusLabel "LINE" 2>/dev/null')
    if ok and output then
        local badge = output:match('"label"="(%d+)"')
        if badge then
            extras.menubar:setTitle("LINE: " .. badge)
        else
            extras.menubar:setTitle("LINE: 0")
        end
    else
        extras.menubar:setTitle("LINE: 0")
    end
end

function extras.init()
    -- Menu bar item
    extras.menubar = hs.menubar.new()
    if extras.menubar then
        extras.menubar:setTitle("LINE: 0")
        extras.menubar:setMenu(function()
            local items = {
                { title = "LINE Switcher", disabled = true },
                { title = "-" },
            }
            for i = 1, 9 do
                local name = config.pinnedContacts[i]
                if name then
                    local modLabel = table.concat(config.pinnedMods, "+")
                    table.insert(items, {
                        title = modLabel .. "+" .. i .. ": " .. name,
                        fn = function() core.openChat(name) end,
                    })
                end
            end
            table.insert(items, { title = "-" })
            table.insert(items, {
                title = "Reload config",
                fn = function() hs.reload() end,
            })
            return items
        end)
    end

    -- Update unread badge every 10 seconds
    extras.badgeTimer = hs.timer.doEvery(10, updateBadge)
    updateBadge()

    -- Go back to previous chat
    extras.hotkeys.back = hs.hotkey.bind({"ctrl"}, "[", function()
        if core.lastChat then
            hs.alert.show("LINE: " .. core.lastChat, 1)
            core.openChat(core.lastChat, true)
        else
            hs.alert.show("No previous chat", 1)
        end
    end)

    -- Reload config
    extras.hotkeys.reload = hs.hotkey.bind({"ctrl", "shift"}, "r", function()
        hs.alert.show("LINE Switcher reloading...", 1)
        hs.reload()
    end)

    -- Test keystroke sequence
    extras.hotkeys.test = hs.hotkey.bind({"ctrl"}, "t", function()
        core.test()
    end)

    -- Debug: show search bar click position
    extras.hotkeys.debug = hs.hotkey.bind({"ctrl"}, "d", function()
        core.debugSearchBarPosition()
    end)
end

function extras.cleanup()
    if extras.menubar then
        extras.menubar:delete()
        extras.menubar = nil
    end
    if extras.badgeTimer then
        extras.badgeTimer:stop()
        extras.badgeTimer = nil
    end
    for _, hk in pairs(extras.hotkeys) do
        hk:delete()
    end
    extras.hotkeys = {}
end

return extras
