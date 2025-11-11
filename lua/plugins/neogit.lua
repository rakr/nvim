return {
  "NeogitOrg/neogit",
  dependencies = {
    "nvim-lua/plenary.nvim", -- required
    "sindrets/diffview.nvim", -- optional - for diffs
    "nvim-telescope/telescope.nvim", -- optional - for telescope integration
  },
  cmd = "Neogit", -- Lazy load when :Neogit command is used

  config = function()
    require "configs.neogit"
  end,
}
