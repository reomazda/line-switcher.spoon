--- LINE Switcher for Hammerspoon
--- Keyboard-driven chat switching for LINE Desktop on macOS
--- https://github.com/reomatsuda/line-switcher.spoon

local pinned = require("line-switcher.pinned")
local search = require("line-switcher.search")
local extras = require("line-switcher.extras")

pinned.init()
search.init()
extras.init()

hs.alert.show("LINE Switcher loaded", 2)
