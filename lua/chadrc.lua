-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "github_dark",
  transparency = false,
  -- theme_toggle = { "seoul256_light", "github_light" },

  hl_override = {
    Comment = { italic = true },
    -- ["@comment"] = { italic = true },
    ["@keyword"] = { fg = "white" },
    ["@keyword.modifier"] = { fg = "base0E" },
    Type = { fg = "dark_purple" },
    NeoTreeNormal = { bg = "darker_black" },
    NeoTreeNormalNC = { bg = "darker_black" },

    -- Add Neogit overrides here:
    NeogitDiffAdd = { fg = "green", bg = "black" },
    NeogitDiffDelete = { fg = "red", bg = "black" },
    NeogitDiffContext = { fg = "light_grey", bg = "black" },
    NeogitHunkHeader = { fg = "blue", bg = "one_bg2", bold = true },
    NeogitDiffAddHighlight = { fg = "green", bg = "one_bg" },
    NeogitDiffDeleteHighlight = { fg = "red", bg = "one_bg" },
    NeogitDiffContextHighlight = { fg = "white", bg = "black" },
  },
  hl_add = {
    ["@attribute"] = { fg = "orange" },
    ["@keyword.modifier"] = { fg = "purple", bold = true },
    ["@keyword.soql"] = { fg = "base0A", bold = true },
  },
  -- changed_themes = {
  --   github_dark = {
  --     base_16 = {
  --       base00 = "#0d1117",
  --     },
  --     base_30 = {
  --       black = "#0d1117",
  --     },
  --   },
  -- },
}

M.nvdash = {
  load_on_startup = false,
  header = {
    "                 ░░                                     ",
    "               ░░░░░░                                   ",
    "              ▒▒▒░░                                     ",
    "              ▒▒▒▒░▒░░                                  ",
    "              ▒▒▒▒▒░░░                                  ",
    "            ▒▒▓▒▒▓▒▒▒▓██ ▓▓                             ",
    "             ░ ░▒▒░▒▒ ░  ░                              ",
    "              ░▓▒░  ░    ▒                              ",
    "               ▓▒▒▒▒▒▓███▓▓                             ",
    "               ▒▒▓▓▓▒▒░░░ ▓░                            ",
    "               ░██▓█▓▓▓▓░                               ",
    "               ▒▒▒▓█▓▒▒▒                                ",
    "             ▓░ ▒▒▒▓▓█▓▒                                ",
    "          ░▓▓▓▓███▒░▒  ░  ▓                             ",
    "     ▓████▓▒▓▓▓██▓▓█▓░    ░ ▒  ██▒▒                     ",
    "    ▓▓▓▓▓▓██▓▓▓▓▓▓▓▓▓▒▒▒▒ ▓░░▓░▒ ██▓                    ",
    "   ▓▓▓▓▓▓▒▓█▓██▓▒▓▓▓▓▒▓▒▒▒▒▒▒ ░ ▓▒▒██                   ",
    "   ▒▓▓█▓█▓▓▓▓████▒▓▓▓▒▒░▒▒▒▒▓▒▒▒░▒▓░██▓▒░               ",
    "   ▓▓▓▓█▓█▓▓▓▓▓▒▓█▒▒▒▓▒░░░░▓▓▒▒▒▒▒▒░▒██▓▓▒░             ",
    "   ▓▓▓██▓█▓█▓▓▓▒░██▓▓▒▓▓░▒░▒▒▓▓▓▓▓▒▒░█▓▓██▒▒            ",
    "   ▓▓▓███████▓▓▓▒░██▓▓▓▒▓▒▒░▒▓▓▓█▓▒▓▒▒██░ ▓▒            ",
    "   ▓▓▓████████▒     █▓▓▓▓▒▓▒ ▒▓▓▓▓▒▓▒▒▓▓ █  ▒           ",
    "    █▓▓▓███▓          ▓█▓█▓▓▓ ▓▓▓▒▓▒▓▒█▒▒░              ",
    "     █▓▓█▓░ ░                 ░▒                        ",
    "     ▓██▓▒░░░▒░░              ▓▓░   ░                   ",
    "      █████▒▒▒▒▒▒▒░             ░▒▒░            ░░░     ",
    "       ▓█████▒▒▒▒▒▒░░               ▒█▒▒░░░       ░     ",
    "        ████████▒▒▒▒░░    ░            ░▒▒▒▒",
  },
}

M.ui = {
  tabufline = {
    lazyload = false,
    order = { "treeOffset", "buffers", "tabs", "btns" },
    modules = nil,
    bufwidth = 21,
  },

  statusline = {
    theme = "vscode_colored",
    order = { "mode", "file", "git", "%=", "lsp_msg", "diagnostics", "lsp", "cwd", "cursor" },
    modules = {},
  },

  cmp = {
    lspkind_text = true,
    style = "flat_dark", -- default/flat_light/flat_dark/atom/atom_colored
    format_colors = {
      lsp = true,
    },
  },

  nvdash = {
    load_on_startup = true,
    header = {
      "header",
    },
  },
}
return M
