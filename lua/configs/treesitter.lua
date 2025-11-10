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

parser_config.sosl = {
  install_info = {
    url = "https://github.com/aheber/tree-sitter-sfapex",
    files = { "sosl/src/parser.c" },
    branch = "main",
  },
  filetype = "sosl",
}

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

    -- Config
    "toml",
    "yaml",
    "json",
    "jsonc",

    -- Salesforce
    "apex",
    "soql",
    "sosl",
  },

  highlight = {
    enable = true,
    use_languagetree = true,
  },

  indent = { enable = true },
}

require("nvim-treesitter.configs").setup(options)
