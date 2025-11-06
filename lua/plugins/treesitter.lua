return {
  "nvim-treesitter/nvim-treesitter",
  event = { "BufReadPost", "BufNewFile" },
  build = ":TSUpdate",
  opts = {
    ensure_installed = {
      -- Your languages
      "lua",
      "vim",
      "vimdoc",
      "apex",  -- Will auto-install once configured
      -- Add more as needed
    },
    highlight = {
      enable = true,
      use_languagetree = true,
    },
    indent = {
      enable = true,
    },
  },
  config = function(_, opts)
    -- Register custom parsers BEFORE setup
    local parser_config = require("nvim-treesitter.parsers").get_parser_configs()

    -- Add Apex parser
    parser_config.apex = {
      install_info = {
        url = "https://github.com/aheber/tree-sitter-sfapex",
        files = { "src/parser.c" },
        branch = "main",
        location = "apex"
      },
      filetype = "apex",
    }

    -- Add SOQL parser (optional)
    parser_config.soql = {
      install_info = {
        url = "https://github.com/aheber/tree-sitter-soql",
        files = { "src/parser.c" },
        branch = "main",
        location = "soql"
      },
      filetype = "soql",
    }

    -- Now run setup
    require("nvim-treesitter.configs").setup(opts)
  end,
}
