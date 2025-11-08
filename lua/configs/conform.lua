local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    css = { "prettier" },
    html = { "prettier" },
    javascript = { "prettier" },
    typescript = { "prettier" },
    json = { "prettier" },
    yaml = { "prettier" },
    markdown = { "prettier" },
    toml = { "taplo" },
    apex = { "prettier_apex" },
  },

  format_on_save = {
    timeout_ms = 500,
    lsp_fallback = true,
  },

  -- Custom formatter definitions
  formatters = {
    prettier_apex = {
      command = "prettier",
      args = {
        "--plugin=prettier-plugin-apex",
        "--stdin-filepath",
        "$FILENAME",
      },
      stdin = true,
    },
  },
}

return options
