return {
  "stevearc/aerial.nvim",
  keys = {
    { "<leader>lo", "<cmd>AerialToggle<cr>", desc = "Toggle outline" },
  },
  opts = {
    layout = {
      default_direction = "right",
      max_width = { 40, 0, 2 },
      width = nil,
      min_width = { 40, 0.2 },
    },
    highlight_on_hover = false,
    attach_mode = "global",
  },
}
