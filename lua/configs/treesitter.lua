local options = {
  ensure_installed = {
    -- Add your languages here
    "apex",
    "lua",

    "vim",
    "vimdoc",
    -- etc...
  },

  highlight = {
    enable = true,
    use_languagetree = true,
  },

  indent = { enable = true },
}

-- Add custom parser configurations before setup
local parser_config = require("nvim-treesitter.parsers").get_parser_configs()

-- Add Apex parser
parser_config.apex = {
  -- parser configuration here
}

-- Add SOQL parser
parser_config.soql = {
  -- parser configuration here
}

-- Setup treesitter
require("nvim-treesitter.configs").setup(options)
