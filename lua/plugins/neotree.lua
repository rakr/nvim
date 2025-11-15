return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons", "MunifTanjim/nui.nvim" },
  cmd = "Neotree",
  keys = {
    { "<leader>ef", "<cmd>Neotree toggle source=filesystem<cr>", desc = "File Explorer" },
    { "<leader>ee", "<cmd>Neotree reveal<cr>", desc = "Reveal current file" },
    { "<leader>eb", "<cmd>Neotree toggle source=buffers<cr>", desc = "Buffer Explorer" },
    { "<leader>eg", "<cmd>Neotree toggle source=git_status<cr>", desc = "Git Explorer" },
  },
  config = function()
    require "configs.neotree"
  end,
}
