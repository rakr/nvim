-- Subtle Light — a warm, muted light theme
-- Ported from the VSCode "Subtle" theme

local M = {}

M.base_30 = {
  white = "#292621", -- main foreground
  darker_black = "#edebe8", -- sidebar/panel bg
  black = "#FAF9F5", -- editor bg
  black2 = "#F0EDEA", -- slightly darker bg
  one_bg = "#E4E1DC", -- UI elements bg
  one_bg2 = "#D9D6CF", -- borders, separators
  one_bg3 = "#CDC8BF", -- heavier UI elements
  grey = "#BDB8AD",
  grey_fg = "#B6AD9A", -- matches comment color
  grey_fg2 = "#AEB1B7",
  light_grey = "#817C72", -- muted/description text
  red = "#cf222e",
  baby_pink = "#ff818b",
  pink = "#bf3989",
  line = "#D9D6CF", -- vertsplit, borders
  green = "#1a7f37",
  vibrant_green = "#4ac26b",
  blue = "#0969da",
  nord_blue = "#0550ae",
  yellow = "#9a6700",
  sun = "#d4a72c",
  purple = "#8250df",
  dark_purple = "#6639ba",
  teal = "#1b7c83",
  orange = "#bc4c00",
  cyan = "#3192aa",
  statusline_bg = "#F0EDEA",
  lightbg = "#E4E1DC",
  pmenu_bg = "#0969da",
  folder_bg = "#817C72",
}

-- base16 semantic mapping:
-- 00-07: backgrounds → foregrounds (light to dark for light themes)
-- 08: variables   09: constants/numbers  0A: classes
-- 0B: strings     0C: support/regex      0D: functions
-- 0E: keywords    0F: deprecated/embedded
M.base_16 = {
  base00 = "#FAF9F5", -- bg
  base01 = "#edebe8", -- lighter bg (line highlight)
  base02 = "#D9D6CF", -- selection
  base03 = "#B6AD9A", -- comments
  base04 = "#817C72", -- dark foreground (line numbers)
  base05 = "#292621", -- default foreground
  base06 = "#2D2006", -- light foreground
  base07 = "#292621", -- lightest foreground
  base08 = "#896725", -- variables
  base09 = "#063289", -- constants, numbers, booleans
  base0A = "#B29762", -- classes, CSS properties
  base0B = "#063289", -- strings
  base0C = "#245A89", -- support, regex, readwrite vars
  base0D = "#2D2006", -- functions, methods
  base0E = "#728FCB", -- keywords, storage
  base0F = "#896724", -- tag attributes, deprecated
}

M.polish_hl = {
  whichkey = {
    WhichKeyDesc = { fg = M.base_30.white },
    WhichKey = { fg = M.base_30.white },
  },

  tbline = {
    TbLineThemeToggleBtn = {
      fg = M.base_30.black,
      bg = M.base_30.white,
    },
  },

  statusline = {
    St_pos_text = { fg = M.base_30.white },
  },

  syntax = {
    ["@comment"] = { fg = M.base_16.base03, italic = true },
    ["@punctuation"] = { fg = "#CDC8BF" },
    ["@variable"] = { fg = "#896725" },
    ["@variable.builtin"] = { fg = "#B29762" },
    ["@property"] = { fg = "#896725" },
    ["@string"] = { fg = "#063289" },
    ["@number"] = { fg = "#063289" },
    ["@boolean"] = { fg = "#063289" },
    ["@constant"] = { fg = "#896725" },
    ["@constant.builtin"] = { fg = "#063289" },
    ["@keyword"] = { fg = "#728FCB" },
    ["@keyword.storage"] = { fg = "#063289" },
    ["@function"] = { fg = "#2D2006" },
    ["@function.call"] = { fg = "#2D2006" },
    ["@function.builtin"] = { fg = "#2D2006" },
    ["@type"] = { fg = "#2D2006" },
    ["@type.builtin"] = { fg = "#2D2006" },
    ["@constructor"] = { fg = "#B29762" },
    ["@tag"] = { fg = "#2D2006" },
    ["@tag.attribute"] = { fg = "#896724" },
    ["@module"] = { fg = "#B29762" },
  },
}

M.type = "light"

M = require("base46").override_theme(M, "subtle_light")

return M
