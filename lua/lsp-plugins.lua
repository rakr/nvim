return {
  "williamboman/mason.nvim",
  opts = {
    ensure_installed = {
      "taplo", -- TOML LSP and formatter
      "stylua", -- Lua formatter (you're using this)
      "prettier", -- HTML/CSS formatter (you're using this)
      -- Add other tools as needed
    },
  },
}
