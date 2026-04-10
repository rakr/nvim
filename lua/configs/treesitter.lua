-- nvim-treesitter `main` branch config (Neovim 0.12+).
-- The main branch is a full rewrite: there is no `ensure_installed`,
-- no built-in `highlight`/`indent`/`incremental_selection` modules.
-- Features must be enabled explicitly via FileType autocmds.

-- 1. Register custom Salesforce parsers via the `User TSUpdate` event.
--    This is the supported way to add parsers that aren't in the official list.
vim.api.nvim_create_autocmd("User", {
  pattern = "TSUpdate",
  callback = function()
    local parsers = require "nvim-treesitter.parsers"

    parsers.apex = {
      install_info = {
        url = "https://github.com/aheber/tree-sitter-sfapex",
        branch = "main",
        location = "apex",
      },
    }

    parsers.soql = {
      install_info = {
        url = "https://github.com/aheber/tree-sitter-sfapex",
        branch = "main",
        location = "soql",
      },
    }

    parsers.sosl = {
      install_info = {
        url = "https://github.com/aheber/tree-sitter-sfapex",
        branch = "main",
        location = "sosl",
      },
    }
  end,
})

-- 2. Configure install dir (optional — default is fine).
require("nvim-treesitter").setup {
  install_dir = vim.fn.stdpath "data" .. "/site",
}

-- 3. Ensure parsers are installed (async; no-op if already present).
local parsers_to_install = {
  -- Core
  "lua",
  "vim",
  "vimdoc",

  -- Web
  "html",
  "css",
  "javascript",
  "typescript",
  "tsx",

  -- Config
  "toml",
  "yaml",
  "json",

  -- Salesforce
  "apex",
  "soql",
  "sosl",
}
require("nvim-treesitter").install(parsers_to_install)

-- 4. Enable highlighting + indentation per filetype.
local filetypes_with_treesitter = {
  "lua",
  "vim",
  "help", -- vimdoc
  "html",
  "css",
  "javascript",
  "typescript",
  "tsx",
  "typescriptreact",
  "javascriptreact",
  "toml",
  "yaml",
  "json",
  "jsonc",
  "apex",
  "soql",
  "sosl",
}

-- jsonc is no longer a separate parser on main; reuse the json parser.
vim.treesitter.language.register("json", "jsonc")

vim.api.nvim_create_autocmd("FileType", {
  pattern = filetypes_with_treesitter,
  callback = function(args)
    -- Highlighting (provided by Neovim core).
    pcall(vim.treesitter.start, args.buf)
    -- Experimental treesitter-based indentation.
    vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})
