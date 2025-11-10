require("neo-tree").setup {
  sources = { "filesystem", "buffers", "git_status" },
  source_selector = {
    winbar = true, -- or statusline = true for older versions
    content_layout = "center",
    tabs_layout = "equal",
    show_separator_on_edge = true,
  },
  filesystem = {
    filtered_items = { hide_dotfiles = false, hide_gitignored = false },
  },
  default_component_configs = {
    git_status = {
      symbols = {
        added = "A",
        modified = "M",
        deleted = "D",
        renamed = "R",
        untracked = "?",
        ignored = "I",
        unstaged = "•",
        staged = "✓",
        conflict = "×",
      },
    },
  },
}

vim.keymap.set("n", "<leader>e", ":Neotree toggle source=filesystem<CR>", { desc = "File Explorer" })
vim.keymap.set("n", "<leader>b", ":Neotree toggle source=buffers<CR>", { desc = "Buffer Explorer" })
vim.keymap.set("n", "<leader>g", ":Neotree toggle source=git_status<CR>", { desc = "Git Explorer" })
