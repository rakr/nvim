require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "taplo" }
vim.lsp.enable(servers)

vim.lsp.config.apex_ls = {
  cmd = {
    "java",
    "-jar",
    vim.fn.expand "~/.config/salesforce/apex-jorje-lsp.jar",
  },
  filetypes = { "apex", "cls", "trigger" },
  root_markers = { "sfdx-project.json", ".git" },
  settings = {
    apex = {
      enable_semantic_highlighting = false,
      enable_completion_statistics = false,
    },
  },
  -- Add more configuration here
}

vim.lsp.enable "apex_ls"
-- read :h vim.lsp.config for changing options of lsp servers
