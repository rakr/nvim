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
