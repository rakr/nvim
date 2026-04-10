require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "<leader>ww", ":set wrap! linebreak!<CR>", { desc = "Toggle wrapping" })

-- Smart split/tmux navigation (no plugin, no lag)
-- Tries Neovim split first, falls back to tmux pane at edges
local function smart_move(direction, tmux_flag)
  local curwin = vim.api.nvim_get_current_win()
  vim.cmd("wincmd " .. direction)
  if curwin == vim.api.nvim_get_current_win() then
    vim.fn.system("tmux select-pane " .. tmux_flag)
  end
end

map("n", "<C-h>", function() smart_move("h", "-L") end, { silent = true, desc = "Move left (split/tmux)" })
map("n", "<C-j>", function() smart_move("j", "-D") end, { silent = true, desc = "Move down (split/tmux)" })
map("n", "<C-k>", function() smart_move("k", "-U") end, { silent = true, desc = "Move up (split/tmux)" })
map("n", "<C-l>", function() smart_move("l", "-R") end, { silent = true, desc = "Move right (split/tmux)" })

map("n", "<M-Left>",  function() smart_move("h", "-L") end, { silent = true, desc = "Move left (split/tmux)" })
map("n", "<M-Down>",  function() smart_move("j", "-D") end, { silent = true, desc = "Move down (split/tmux)" })
map("n", "<M-Up>",    function() smart_move("k", "-U") end, { silent = true, desc = "Move up (split/tmux)" })
map("n", "<M-Right>", function() smart_move("l", "-R") end, { silent = true, desc = "Move right (split/tmux)" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- Disable NvChad's default nvim-tree mappings
vim.keymap.del("n", "<leader>h")
vim.keymap.del("n", "<leader>e")
vim.keymap.del("n", "<C-n>")

-- Override with NvimTree toggle
map("n", "<C-n>", "<cmd>NvimTreeToggle<cr>", { desc = "Toggle File Explorer" })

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
map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit all" })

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

-- VSCode-style keybindings
map("n", "<C-p>", "<cmd>Telescope find_files hidden=true<cr>", { desc = "Find files" })
map("n", "<C-S-p>", "<cmd>Telescope commands<cr>", { desc = "Command palette" })
map("n", "<leader>cp", "<cmd>Telescope commands<cr>", { desc = "Command palette" })

map("n", "<F2>", vim.lsp.buf.rename, { desc = "Rename symbol" })
map("n", "<F12>", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "<S-F12>", vim.lsp.buf.references, { desc = "Find references" })
map("n", "<C-t>", "<cmd>Telescope lsp_workspace_symbols<cr>", { desc = "Go to symbol (workspace)" })

-- Move lines up/down (Alt+Shift to avoid conflict with split navigation)
map("n", "<M-S-Up>", "<cmd>m .-2<cr>==", { desc = "Move line up" })
map("n", "<M-S-Down>", "<cmd>m .+1<cr>==", { desc = "Move line down" })
map("v", "<M-S-Up>", ":m '<-2<cr>gv=gv", { desc = "Move selection up" })
map("v", "<M-S-Down>", ":m '>+1<cr>gv=gv", { desc = "Move selection down" })
