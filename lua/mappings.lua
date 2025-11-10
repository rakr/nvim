require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
map("n", "<leader>e", ":Neotree toggle source=filesystem<CR>")
map("n", "<leader>b", ":Neotree toggle source=buffers<CR>")
map("n", "<leader>g", ":Neotree toggle source=git_status<CR>")
