return {
  "williamboman/mason.nvim",
  opts = {
    ensure_installed = {
      -- LSP Servers
      "css-lsp",
      "eslint-lsp", -- ESLint integration
      "html-lsp",
      "json-lsp",
      "tailwindcss-language-server",
      "taplo", -- TOML LSP and formatter
      "markdown-oxide", -- Markdown LSP (wiki-links, references, Obsidian support)
      "typescript-language-server", -- TypeScript/JavaScript LSP
      "vscode-langservers-extracted", -- Provides JSON LSP

      -- Formatters
      "eslint_d", -- Fast ESLint daemon for formatting
      "prettier", -- HTML/CSS formatter
      "rustywind",
      "stylua", -- Lua formatter
    },
  },
}
