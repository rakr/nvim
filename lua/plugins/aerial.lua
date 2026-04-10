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
  config = function(_, opts)
    require("aerial").setup(opts)
    require("telescope").load_extension "aerial"
    require("telescope").setup {
      extensions = {
        aerial = {
          col1_width = 4,
          col2_width = 30,
          format_symbol = function(symbol_path, filetype)
            if filetype == "json" or filetype == "yaml" then
              return table.concat(symbol_path, ".")
            else
              return symbol_path[#symbol_path]
            end
          end,
          show_columns = "both",
        },
      },
    }
  end,
}
