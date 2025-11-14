return {
  "NeogitOrg/neogit",
  dependencies = {
    "nvim-lua/plenary.nvim", -- required
    "sindrets/diffview.nvim", -- optional - for diffs
    "nvim-telescope/telescope.nvim", -- optional - for telescope integration
  },
  cmd = "Neogit", -- Lazy load when :Neogit command is used
  
  keys = {
    { "<leader>gg", "<cmd>Neogit<cr>", desc = "Open Neogit" },
    { "<leader>gc", "<cmd>Neogit commit<cr>", desc = "Git commit" },
    { "<leader>gp", "<cmd>Neogit pull<cr>", desc = "Git pull" },
    { "<leader>gP", "<cmd>Neogit push<cr>", desc = "Git push" },
  },

  config = function()
    require "configs.neogit"
  end,
}
