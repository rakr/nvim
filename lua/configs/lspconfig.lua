require("nvchad.configs.lspconfig").defaults()
local nvlsp = require "nvchad.configs.lspconfig"

-- Standard servers with default config
local simple_servers = { "html", "cssls", "taplo" }
vim.lsp.enable(simple_servers)

-- TypeScript with enhanced settings (inlay hints)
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
vim.lsp.config.tailwindcss = {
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

vim.lsp.enable('tailwindcss')

-- Markdown-Oxide (wiki-links, references, Obsidian vault support)
vim.lsp.config("markdown_oxide", {
  cmd = { "markdown-oxide" },
  filetypes = { "markdown" },
  root_markers = { ".obsidian", ".git" },
  on_attach = function(client, bufnr)
    nvlsp.on_attach(client, bufnr)
    -- Enable completion for wiki-links triggered by [[
    if client.server_capabilities.completionProvider then
      vim.bo[bufnr].completefunc = "v:lua.vim.lsp.omnifunc"
    end
    -- Daily note command
    vim.api.nvim_buf_create_user_command(bufnr, "Daily", function()
      local offset = vim.v.count
      local cmd_str = "today"
      if offset > 0 then
        cmd_str = tostring(offset) .. ":" .. cmd_str
      end
      client:exec_cmd({ title = "daily", command = "jump", arguments = { cmd_str } })
    end, { desc = "Open today's daily note (use count for offset, e.g. 1Daily for tomorrow)" })
  end,
  capabilities = vim.tbl_deep_extend("force", nvlsp.capabilities, {
    workspace = {
      didChangeWatchedFiles = {
        dynamicRegistration = true,
      },
    },
  }),
})
vim.lsp.enable "markdown_oxide"

-- Apex LSP (custom server, uses lspconfig for registration)
local apex_jar = vim.fn.expand "~/.config/salesforce/apex-jorje-lsp.jar"
if vim.uv.fs_stat(apex_jar) then
  local lspconfig = require "lspconfig"
  local configs = require "lspconfig.configs"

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

  lspconfig.apex_ls.setup {
    on_attach = nvlsp.on_attach,
    capabilities = nvlsp.capabilities,
  }
else
  vim.notify("Apex LSP jar not found at: " .. apex_jar, vim.log.levels.WARN)
end
