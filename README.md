# LINE Switcher for Hammerspoon

Keyboard-driven chat switching for [LINE Desktop](https://line.me/en/) on macOS.

LINE Desktop doesn't support switching between chats with keyboard shortcuts. This Hammerspoon plugin adds vim-style quick switching so you never have to reach for the mouse.

## Features

| Shortcut | Action |
|----------|--------|
| `Ctrl+Cmd+1~9` | Jump to pinned chat by number |
| `Ctrl+K` | Focus LINE search bar |
| `Ctrl+[` | Go back to previous chat |
| `Ctrl+Shift+R` | Reload config |
| `Ctrl+T` | Test keystroke sequence |
| `Ctrl+D` | Debug: show search bar click position |

- **Menu bar widget** showing unread message count
- **Clipboard-based input** to avoid IME issues with Japanese/CJK text
- **Configurable timing** for different Mac speeds

## Requirements

- macOS
- [Hammerspoon](https://www.hammerspoon.org/) (`brew install --cask hammerspoon`)
- LINE Desktop
- Accessibility permission for Hammerspoon (System Settings > Privacy & Security > Accessibility)

## Installation

1. Install Hammerspoon if you haven't:

```bash
brew install --cask hammerspoon
```

2. Clone this repo into your Hammerspoon config:

```bash
git clone https://github.com/reomatsuda/line-switcher.spoon.git ~/.hammerspoon/line-switcher
```

3. Add to your `~/.hammerspoon/init.lua`:

```lua
local pinned = require("line-switcher.pinned")
local search = require("line-switcher.search")
local extras = require("line-switcher.extras")

pinned.init()
search.init()
extras.init()
```

4. Reload Hammerspoon (or `Ctrl+Shift+R`).

## Configuration

Edit `~/.hammerspoon/line-switcher/config.lua`:

```lua
-- Match your LINE pinned chat order (top to bottom)
config.pinnedContacts = {
    [1] = "Alice",
    [2] = "Bob",
    [3] = "Work Group",
}
```

### Search bar position

The plugin clicks the search bar in LINE's left sidebar. If the click position is off:

1. Press `Ctrl+D` to show a red debug marker
2. Adjust `searchBarOffset` in `config.lua` until the marker lands on the search bar

```lua
config.searchBarOffset = {
    x = 150,  -- horizontal offset from window left
    y = 80,   -- vertical offset from window top
}
```

### Timing

If actions are too fast for your system, increase the delays:

```lua
config.delays = {
    activate = 0.3,   -- after activating LINE
    navigate = 0.2,   -- after UI navigation
    search   = 0.5,   -- waiting for search results
}
```

### Keybindings

```lua
config.searchHotkey = { mods = {"ctrl"}, key = "k" }
config.pinnedMods = {"ctrl", "cmd"}  -- for Ctrl+Cmd+1~9
```

## How it works

LINE Desktop (Electron) doesn't expose an API for chat navigation. This plugin uses Hammerspoon's `hs.eventtap` to simulate the following sequence:

1. Activate LINE window
2. Click the search bar in the left sidebar
3. Clear existing text
4. Paste the contact name via clipboard (bypasses IME state issues)
5. Wait for search results
6. Select the first result with arrow key + Enter

## Troubleshooting

**Hotkey conflicts**: If `Ctrl+Cmd+number` conflicts with other apps, change `config.pinnedMods` in `config.lua`.

**Search bar click misses**: Use `Ctrl+D` to visualize the click position and adjust `searchBarOffset`.

**Too fast/slow**: Adjust `config.delays` values. Increase if actions are getting lost.

**LINE not found**: Make sure LINE Desktop is running (not just the menu bar agent).

## License

MIT
