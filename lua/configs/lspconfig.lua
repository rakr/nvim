require("nvchad.configs.lspconfig").defaults()

-- Standard servers using the new API
local servers = { "html", "cssls", "ts_ls", "eslint", "taplo" }
vim.lsp.enable(servers)

-- Setup custom Apex LSP
local lspconfig = require "lspconfig"
local configs = require "lspconfig.configs"

-- Check if jar exists
local apex_jar = vim.fn.expand "~/.config/salesforce/apex-jorje-lsp.jar"
if vim.loop.fs_stat(apex_jar) then
  -- Register custom apex_ls configuration
  if not configs.apex_ls then
    configs.apex_ls = {
      default_config = {
        cmd = { "java", "-jar", apex_jar },
        filetypes = { "apex", "cls", "trigger" },
        root_dir = lspconfig.util.root_pattern("sfdx-project.json", ".git"),
        settings = {
          apex = {
            enable_semantic_highlighting = false,
            enable_completion_statistics = false,
          },
        },
      },
    }
  end

  -- Setup the server
  lspconfig.apex_ls.setup {
    -- Optional: Add NvChad's default on_attach and capabilities
    on_attach = require("nvchad.configs.lspconfig").on_attach,
    capabilities = require("nvchad.configs.lspconfig").capabilities,
  }
else
  vim.notify("Apex LSP jar not found at: " .. apex_jar, vim.log.levels.WARN)
end
