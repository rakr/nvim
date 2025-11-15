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
    backends = { "treesitter", "lsp", "markdown", "asciidoc", "man" },
    -- Show more symbol types
    filter_kind = {
      "Class",
      "Constructor",
      "Enum",
      "Function",
      "Interface",
      "Module",
      "Method",
      "Struct",
      "Variable",
      "Field",
      "Property",
    },
  },
}
