require "nvchad.options"

local o = vim.o
o.cursorlineopt = "both" -- to enable cursorline!
o.relativenumber = true
o.timeoutlen = 100 -- Time in ms to wait for a mapped sequence to complete (default is 1000)
o.wrap = false
