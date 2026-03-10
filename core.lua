local config = require("line-switcher.config")
local core = {}

-- Remember last/current chat for back navigation
core.lastChat = nil
core.currentChat = nil

--- Type text via clipboard (avoids IME issues with Japanese input)
function core.typeText(text, callback)
    local prev = hs.pasteboard.getContents()
    hs.pasteboard.setContents(text)
    hs.timer.doAfter(0.05, function()
        hs.eventtap.keyStroke({"cmd"}, "v")
        hs.timer.doAfter(0.3, function()
            if prev then
                hs.pasteboard.setContents(prev)
            end
            if callback then callback() end
        end)
    end)
end

--- Activate LINE and bring to front
function core.activateLINE(callback)
    local app = hs.application.get("LINE")
    if not app then
        hs.alert.show("LINE is not running")
        return false
    end

    app:activate()

    local win = app:mainWindow()
    if win and win:isMinimized() then
        win:unminimize()
    end

    if callback then
        hs.timer.doAfter(config.delays.activate, callback)
    end
    return true
end

--- Click the search bar in the left sidebar (friend/chat search)
function core.clickSearchBar()
    local app = hs.application.get("LINE")
    if not app then return end
    local win = app:mainWindow()
    if not win then return end

    local frame = win:frame()
    local x = frame.x + config.searchBarOffset.x
    local y = frame.y + config.searchBarOffset.y
    hs.eventtap.leftClick(hs.geometry.point(x, y))
end

--- Focus LINE search bar (for Ctrl+K)
function core.focusLINESearch()
    core.activateLINE(function()
        core.clickSearchBar()
    end)
end

--- Open a chat by name (main logic)
function core.openChat(name, silent)
    if not name or name == "" then return end

    if not silent then
        hs.alert.show("LINE: " .. name, 1)
    end

    core.activateLINE(function()
        core.clickSearchBar()

        hs.timer.doAfter(config.delays.navigate, function()
            -- Clear existing search text
            hs.eventtap.keyStroke({"cmd"}, "a")
            hs.eventtap.keyStroke({}, "delete")

            hs.timer.doAfter(0.1, function()
                -- Paste name via clipboard
                core.typeText(name, function()
                    -- Wait for results, select first one
                    hs.timer.doAfter(config.delays.search, function()
                        hs.eventtap.keyStroke({}, "down")
                        hs.timer.doAfter(0.1, function()
                            hs.eventtap.keyStroke({}, "return")

                            core.lastChat = core.currentChat
                            core.currentChat = name
                        end)
                    end)
                end)
            end)
        end)
    end)
end

--- Debug: show red circle at search bar click position
function core.debugSearchBarPosition()
    core.activateLINE(function()
        local app = hs.application.get("LINE")
        if not app then return end
        local win = app:mainWindow()
        if not win then return end

        local frame = win:frame()
        local x = frame.x + config.searchBarOffset.x
        local y = frame.y + config.searchBarOffset.y

        local circle = hs.drawing.circle(hs.geometry.rect(x - 10, y - 10, 20, 20))
        circle:setFillColor({red = 1, green = 0, blue = 0, alpha = 0.7})
        circle:setStroke(false)
        circle:show()
        hs.alert.show("Search bar pos: x=" .. x .. " y=" .. y, 3)
        hs.timer.doAfter(3, function()
            circle:delete()
        end)
    end)
end

--- Test function
function core.test()
    hs.alert.show("LINE Switcher test...", 2)
    core.openChat("Test")
end

return core
