return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons", "MunifTanjim/nui.nvim" },
  cmd = "Neotree",
  opts = {
    close_if_last_window = true,
    filesystem = { follow_current_file = true, filtered_items = { hide_dotfiles = false } },
  },
  config = function()
    require "configs.neotree"
  end,
}
