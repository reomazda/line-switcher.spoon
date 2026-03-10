local config = {}

-- Pinned chats (Ctrl+Cmd+number to open instantly)
-- Set these to match your LINE pinned chat order (top to bottom)
config.pinnedContacts = {
    [1] = "Alice",
    [2] = "Bob",
    [3] = "Work Group",
    -- [4] = "Family",
    -- ...up to [9]
}

-- Timing adjustments (increase if your Mac is slow)
config.delays = {
    activate = 0.3,   -- wait after activating LINE
    navigate = 0.2,   -- wait after UI navigation
    search   = 0.5,   -- wait for search results to appear
}

-- Search bar click position (offset from window top-left)
-- Use Ctrl+D to show a debug marker and adjust these values
config.searchBarOffset = {
    x = 150,  -- horizontal: center of left sidebar
    y = 80,   -- vertical: below tab bar, on search bar
}

-- Keybindings
config.searchHotkey = { mods = {"ctrl"}, key = "k" }
config.pinnedMods = {"ctrl", "cmd"}

return config
