return {
  "stevearc/conform.nvim",
  event = { "BufReadPost", "BufWritePre" }, -- loads on open/save
  cmd = { "ConformInfo" }, -- :ConformInfo forces load too
  opts = {
    formatters_by_ft = {
      apex = { "prettier_apex" },
      lua = { "stylua" },
      css = { "prettier" },
      html = { "prettier" },
    },
    format_on_save = { timeout_ms = 500, lsp_fallback = true },
    formatters = {
      prettier_apex = {
        command = "prettier",
        args = { "--plugin=prettier-plugin-apex", "--stdin-filepath", "$FILENAME" },
        stdin = true,
      },
    },
  },
}
