require("nvchad.configs.lspconfig").defaults()
local nvlsp = require "nvchad.configs.lspconfig"

-- Standard servers using the new vim.lsp API
local servers = { "html", "cssls", "taplo", "ts_ls", "eslint" }
vim.lsp.enable(servers)

-- TypeScript with enhanced settings
local ts_ls_config = {
  name = "ts_ls",
  cmd = { "typescript-language-server", "--stdio" },
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
  root_markers = { "package.json", "tsconfig.json", "jsconfig.json", ".git" },
  on_attach = nvlsp.on_attach,
  capabilities = nvlsp.capabilities,
  init_options = {
    preferences = {
      disableSuggestions = false,
      includeInlayParameterNameHints = "all",
      includeInlayParameterNameHintsWhenArgumentMatchesName = true,
      includeInlayFunctionParameterTypeHints = true,
      includeInlayVariableTypeHints = true,
      includeInlayPropertyDeclarationTypeHints = true,
      includeInlayFunctionLikeReturnTypeHints = true,
      includeInlayEnumMemberValueHints = true,
    },
  },
}
vim.lsp.config("ts_ls", ts_ls_config)
vim.lsp.enable "ts_ls"

-- ESLint with code actions
local eslint_config = {
  name = "eslint",
  cmd = { "vscode-eslint-language-server", "--stdio" },
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
  root_markers = { ".eslintrc", ".eslintrc.js", ".eslintrc.json", "package.json" },
  on_attach = function(client, bufnr)
    nvlsp.on_attach(client, bufnr)
    vim.api.nvim_create_autocmd("BufWritePre", {
      buffer = bufnr,
      command = "EslintFixAll",
    })
  end,
  capabilities = nvlsp.capabilities,
}
vim.lsp.config("eslint", eslint_config)
vim.lsp.enable "eslint"

-- JSON LSP with SchemaStore (using new API)
local jsonls_config = {
  name = "jsonls",
  cmd = { "vscode-json-language-server", "--stdio" },
  filetypes = { "json", "jsonc" },
  root_markers = { "package.json", ".git" },
  settings = {
    json = {
      schemas = require("schemastore").json.schemas(),
      validate = { enable = true },
    },
  },
}

vim.lsp.config("jsonls", jsonls_config)
vim.lsp.enable "jsonls"

-- TailwindCSS LSP with enhanced settings
local tailwindcss_config = {
  name = "tailwindcss",
  cmd = { "tailwindcss-language-server", "--stdio" },
  filetypes = {
    "html",
    "css",
    "scss",
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
    "vue",
    "svelte",
    "astro",
    "templ",
  },
  root_markers = {
    "tailwind.config.js",
    "tailwind.config.cjs",
    "tailwind.config.mjs",
    "tailwind.config.ts",
    "postcss.config.js",
    "postcss.config.cjs",
    "postcss.config.mjs",
    "postcss.config.ts",
    "package.json",
    ".git",
  },
  on_attach = nvlsp.on_attach,
  capabilities = nvlsp.capabilities,
  settings = {
    tailwindCSS = {
      classAttributes = { "class", "className", "class:list", "classList", "ngClass" },
      lint = {
        cssConflict = "warning",
        invalidApply = "error",
        invalidConfigPath = "error",
        invalidScreen = "error",
        invalidTailwindDirective = "error",
        invalidVariant = "error",
        recommendedVariantOrder = "warning",
      },
      validate = true,
      experimental = {
        classRegex = {
          { "cva\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
          { "cx\\(([^)]*)\\)", "(?:'|\"|`)([^']*)(?:'|\"|`)" },
        },
      },
    },
  },
}

vim.lsp.config("tailwindcss", tailwindcss_config)
vim.lsp.enable "tailwindcss"

-- Setup custom Apex LSP (this still needs the old API for custom servers)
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
    on_attach = require("nvchad.configs.lspconfig").on_attach,
    capabilities = require("nvchad.configs.lspconfig").capabilities,
  }
else
  vim.notify("Apex LSP jar not found at: " .. apex_jar, vim.log.levels.WARN)
end
