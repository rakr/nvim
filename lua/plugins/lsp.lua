return {
  "williamboman/mason.nvim",
  opts = {
    ensure_installed = {
      "taplo", -- TOML LSP and formatter
      "stylua", -- Lua formatter (you're using this)
      "prettier", -- HTML/CSS formatter (you're using this)
      "typescript-language-server", -- TypeScript/JavaScript LSP
      "eslint-lsp", -- ESLint integration (optional but recommended)
      "eslint_d", -- Fast ESLint daemon for formatting
      "json-lsp",
      "tailwindcss-language-server", -- TailwindCSS LSP
      -- Add other tools as needed
    },
  },
}
