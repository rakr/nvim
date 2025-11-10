require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "<leader>ww", ":set wrap!<CR>", { desc = "Toggle wrapping" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
map("n", "<leader>e", ":Neotree toggle source=filesystem<CR>", { desc = "Open file explorer" })
map("n", "<leader>b", ":Neotree toggle source=buffers<CR>", { desc = "Open buffer explorer" })
map("n", "<leader>g", ":Neotree toggle source=git_status<CR>", { desc = "Open git explorer" })

vim.keymap.del("n", "<leader>h")
map("n", "<leader>th", function()
  require("nvchad.term").new { pos = "sp" }
end, { desc = "Terminal horizontal" })
