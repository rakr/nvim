require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "<leader>ww", ":set wrap!<CR>", { desc = "Toggle wrapping" })

-- Navigate between splits
map("n", "<M-Left>", "<C-w>h", { desc = "Move to left split" })
map("n", "<M-Right>", "<C-w>l", { desc = "Move to right split" })
map("n", "<M-Up>", "<C-w>k", { desc = "Move to upper split" })
map("n", "<M-Down>", "<C-w>j", { desc = "Move to lower split" })

-- Resize splits
map("n", "<M-S-Left>", "<C-w><", { desc = "Decrease split width" })
map("n", "<M-S-Right>", "<C-w>>", { desc = "Increase split width" })
map("n", "<M-S-Up>", "<C-w>-", { desc = "Decrease split height" })
map("n", "<M-S-Down>", "<C-w>+", { desc = "Increase split height" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- Disable NvChad's default nvim-tree mappings
vim.keymap.del("n", "<leader>h")
vim.keymap.del("n", "<leader>e")
vim.keymap.del("n", "<C-n>")

-- Override with NeoTree toggle
map("n", "<C-n>", "<cmd>Neotree toggle source=filesystem<cr>", { desc = "Toggle File Explorer" })

map("n", "<M-h>", function()
  require("nvchad.term").toggle { pos = "sp", id = "horizontal_term" }
end, { desc = "Toggle horizontal terminal" })

-- Theme picker
map("n", "<leader>th", function()
  require("nvchad.themes").open { style = "flat" }
end, { desc = "Open theme picker compact" })

-- Quickfix navigation
map("n", "]q", "<cmd>cnext<cr>", { desc = "Next quickfix item" })
map("n", "[q", "<cmd>cprev<cr>", { desc = "Previous quickfix item" })
map("n", "<leader>qo", "<cmd>copen<cr>", { desc = "Open quickfix list" })
map("n", "<leader>qc", "<cmd>cclose<cr>", { desc = "Close quickfix list" })
map("n", "<leader>qd", function()
  vim.diagnostic.setqflist()
  vim.cmd "copen"
end, { desc = "Diagnostics to quickfix" })

-- Location list (per-window quickfix)
map("n", "]l", function()
  pcall(function() vim.cmd("lnext") end)
end, { desc = "Next location item" })
map("n", "[l", function()
  pcall(function() vim.cmd("lprev") end)
end, { desc = "Previous location item" })
map("n", "<leader>ll", function()
  pcall(function() vim.cmd("lopen") end)
end, { desc = "Open location list" })
map("n", "<leader>lc", "<cmd>lclose<cr>", { desc = "Close location list" })
