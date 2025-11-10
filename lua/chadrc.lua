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
    ["@comment"] = { italic = true },
    ["@keyword"] = { fg = "white" },
    ["@keyword.modifier"] = { fg = "base0E" },
    Type = { fg = "dark_purple" },
    NeoTreeNormal = { bg = "darker_black" },
    NeoTreeNormalNC = { bg = "darker_black" },
  },
  hl_add = {
    ["@attribute"] = { fg = "orange" },
    ["@keyword.modifier"] = { fg = "purple", bold = true },
    ["@keyword.soql"] = { fg = "base0A", bold = true },
  },
}

-- M.nvdash = { load_on_startup = true }
M.ui = {
  tabufline = {
    lazyload = false,
  },
}
return M
