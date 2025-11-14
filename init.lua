vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },

  { import = "plugins" },
}, lazy_config)

-- Custom filetype detection
vim.filetype.add {
  -- Extensions
  extension = {
    -- Apex (Salesforce)
    cls = "apex",
    trigger = "apex",
    apex = "apex",
    soql = "soql",
    sosl = "sosl",

    -- JavaScript/TypeScript variants
    mjs = "javascript",
    cjs = "javascript",

    -- Config files that should be JSON
    jsonc = "jsonc",
  },

  -- Specific filenames
  filename = {
    -- Apex
    ["*.cls"] = "apex",
    ["*.trigger"] = "apex",

    -- JSON config files (with comments)
    [".eslintrc.json"] = "jsonc",
    ["tsconfig.json"] = "jsonc",
    ["jsconfig.json"] = "jsonc",
    [".prettierrc"] = "json",
    [".babelrc"] = "json",
  },

  -- Pattern matching
  pattern = {
    ["tsconfig*.json"] = "jsonc",
    ["*.config.js"] = "javascript",
    ["*.config.ts"] = "typescript",
  },
}

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")
dofile(vim.g.base46_cache .. "syntax")
dofile(vim.g.base46_cache .. "treesitter")

require("telescope").setup {
  extensions = {
    aerial = {
      -- Set the width of the first two columns (the second
      -- is relevant only when show_columns is set to 'both')
      col1_width = 4,
      col2_width = 30,
      -- How to format the symbols
      format_symbol = function(symbol_path, filetype)
        if filetype == "json" or filetype == "yaml" then
          return table.concat(symbol_path, ".")
        else
          return symbol_path[#symbol_path]
        end
      end,
      -- Available modes: symbols, lines, both
      show_columns = "both",
    },
  },
}

require "options"
require "autocmds"

vim.schedule(function()
  require "mappings"
end)
