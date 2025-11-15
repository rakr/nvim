require "nvchad.options"

local o = vim.o

-- Existing options
o.cursorlineopt = "both" -- to enable cursorline!
o.relativenumber = true
o.timeoutlen = 100 -- Time in ms to wait for a mapped sequence to complete (default is 1000)
o.wrap = false

-- Enhanced options
o.scrolloff = 8 -- Keep 8 lines above/below cursor
o.sidescrolloff = 8 -- Keep 8 columns left/right of cursor
o.updatetime = 250 -- Faster CursorHold events (default 4000ms)
o.mouse = "a" -- Enable mouse support
o.clipboard = "unnamedplus" -- Use system clipboard
o.undofile = true -- Persistent undo
o.ignorecase = true -- Case insensitive search
o.smartcase = true -- Unless capital letters used

-- Show invisible characters
o.list = true -- Enable display of invisible characters
o.listchars = "tab:→ ,lead:·,trail:·,nbsp:␣,extends:»,precedes:«" -- Characters to show
