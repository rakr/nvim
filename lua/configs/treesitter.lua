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
  incremental_selection = {
    enable = true,
    keymaps = {
      init_selection = "<CR>",
      node_incremental = "<CR>",
      scope_incremental = "<S-CR>",
      node_decremental = "<BS>",
    },
  },
  textobjects = {
    select = {
      enable = true,
      lookahead = true,
      keymaps = {
        ["af"] = "@function.outer",
        ["if"] = "@function.inner",
        ["ac"] = "@class.outer",
        ["ic"] = "@class.inner",
        ["aa"] = "@parameter.outer",
        ["ia"] = "@parameter.inner",
      },
    },
    move = {
      enable = true,
      set_jumps = true,
      goto_next_start = {
        ["]f"] = "@function.outer",
        ["]c"] = "@class.outer",
      },
      goto_next_end = {
        ["]F"] = "@function.outer",
        ["]C"] = "@class.outer",
      },
      goto_previous_start = {
        ["[f"] = "@function.outer",
        ["[c"] = "@class.outer",
      },
      goto_previous_end = {
        ["[F"] = "@function.outer",
        ["[C"] = "@class.outer",
      },
    },
  },

  indent = { enable = true },
}

require("nvim-treesitter.configs").setup(options)
