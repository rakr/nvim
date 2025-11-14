local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    css = { "prettier", "rustywind" },
    html = { "prettier", "rustywind" },
    javascript = { "prettier", "eslint_d", "rustywind" },
    typescript = { "prettier", "eslint_d", "rustywind" },
    javascriptreact = { "prettier", "eslint_d", "rustywind" },
    typescriptreact = { "prettier", "eslint_d", "rustywind" },
    json = { "prettier" },
    yaml = { "prettier" },
    markdown = { "prettier" },
    toml = { "taplo" },
    apex = { "prettier_apex" },
    vue = { "prettier", "rustywind" },
    svelte = { "prettier", "rustywind" },
    astro = { "prettier", "rustywind" },
  },

  format_on_save = {
    timeout_ms = 1000,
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
    rustywind = {
      command = "rustywind",
      args = { "--stdin" },
      stdin = true,
    },
  },
}

return options
