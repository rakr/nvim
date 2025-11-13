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

-- Disable NvChad's default nvim-tree mappings and remap to NeoTree
vim.keymap.del("n", "<leader>h")
vim.keymap.del("n", "<leader>e")
vim.keymap.del("n", "<C-n>")

-- Override with NeoTree
map("n", "<C-n>", "<cmd>Neotree toggle<cr>", { desc = "Toggle file explorer" })
map("n", "<leader>e", "<cmd>Neotree focus<cr>", { desc = "Focus file explorer" })

map("n", "<M-h>", function()
  require("nvchad.term").toggle { pos = "sp", id = "horizontal_term" }
end, { desc = "Toggle horizontal terminal" })

-- Theme picker
map("n", "<leader>th", function()
  require("nvchad.themes").open { style = "flat" }
end, { desc = "Open theme picker compact" })
