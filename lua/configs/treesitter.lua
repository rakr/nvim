-- Register custom parsers FIRST
local parser_config = require("nvim-treesitter.parsers").get_parser_configs()

parser_config.apex = {
  install_info = {
    url = "https://github.com/aheber/tree-sitter-sfapex",
    files = { "apex/src/parser.c" },
    branch = "main",
  },
  filetype = "apex",
}

parser_config.soql = {
  install_info = {
    url = "https://github.com/aheber/tree-sitter-sfapex",
    files = { "soql/src/parser.c" },
    branch = "main",
  },
  filetype = "soql",
}

-- THEN setup Treesitter
local options = {
  ensure_installed = {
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
    "jsx",

    -- Config
    "toml",
    "yaml",
    "json",
    "jsonc",

    -- Salesforce
    "apex",
    "soql",
  },

  highlight = {
    enable = true,
    use_languagetree = true,
  },

  indent = { enable = true },
}

require("nvim-treesitter.configs").setup(options)
