require "nvchad.autocmds"

local autocmd = vim.api.nvim_create_autocmd
-- Highlight yanked text
autocmd("TextYankPost", {
  desc = "Highlight when yanking text",
  group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

-- Remove trailing whitespace on save
autocmd("BufWritePre", {
  desc = "Remove trailing whitespace",
  group = vim.api.nvim_create_augroup("trim-whitespace", { clear = true }),
  pattern = "*",
  callback = function()
    local save_cursor = vim.fn.getpos "."
    vim.cmd [[%s/\s\+$//e]]
    vim.fn.setpos(".", save_cursor)
  end,
})

-- Restore cursor position
autocmd("BufReadPost", {
  desc = "Restore cursor position",
  group = vim.api.nvim_create_augroup("restore-cursor", { clear = true }),
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Auto-reload buffers when changed externally
vim.o.autoread = true
autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
  desc = "Reload buffer when changed externally",
  group = vim.api.nvim_create_augroup("auto-reload", { clear = true }),
  callback = function()
    if vim.fn.getcmdwintype() == "" then
      vim.cmd "checktime"
    end
  end,
})

-- Telescope selection highlight (base46 doesn't cover this)
autocmd("ColorScheme", {
  desc = "Set Telescope selection highlight",
  group = vim.api.nvim_create_augroup("telescope-hl", { clear = true }),
  callback = function()
    vim.api.nvim_set_hl(0, "TelescopeSelection", { fg = "#0d1117", bg = "#b3d7ff", bold = true })
  end,
})
-- also apply immediately for the current colorscheme
vim.api.nvim_set_hl(0, "TelescopeSelection", { fg = "#0d1117", bg = "#b3d7ff", bold = true })

-- Auto-switch theme based on macOS appearance
autocmd("FocusGained", {
  desc = "Switch theme based on macOS dark/light mode",
  group = vim.api.nvim_create_augroup("auto-theme", { clear = true }),
  callback = function()
    local handle = io.popen "defaults read -g AppleInterfaceStyle 2>/dev/null"
    if not handle then
      return
    end
    local result = handle:read "*a"
    handle:close()
    local system_dark = result:match "Dark" ~= nil
    local opts = require("nvconfig").base46
    local dark_theme = "github_dark"
    local light_theme = "blossom_light"
    local want = system_dark and dark_theme or light_theme
    if opts.theme ~= want then
      opts.theme = want
      require("base46").load_all_highlights()
      -- Fire ColorScheme event so barbecue/navic update their highlights
      vim.api.nvim_exec_autocmds("ColorScheme", {})
    end
  end,
})

-- Close certain windows with 'q'
autocmd("FileType", {
  desc = "Close with 'q'",
  group = vim.api.nvim_create_augroup("close-with-q", { clear = true }),
  pattern = {
    "help",
    "lspinfo",
    "man",
    "qf",
    "query",
    "checkhealth",
    "startuptime",
  },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
  end,
})
