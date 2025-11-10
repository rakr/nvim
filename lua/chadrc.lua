-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "blossom_light",
  -- theme_toggle = { "seoul256_light", "github_light" },

  hl_override = {
    Comment = { italic = true },
    ["@comment"] = { italic = true },

    -- Neo-tree window basics
    NeoTreeNormal = { bg = "black2" },
    NeoTreeNormalNC = { bg = "black2" },
    NeoTreeCursorLine = { bg = "one_bg2" },
    NeoTreeWinSeparator = { fg = "black2", bg = "black2" },

    -- Source selector (the tabs in your screenshot)
    NeoTreeSourceSelectorWinBar = { fg = "white", bg = "statusline_bg", bold = true },
    NeoTreeSourceSelectorTabInactive = { fg = "light_grey", bg = "statusline_bg" },
    NeoTreeSourceSelectorTabActive = { fg = "white", bg = "pink", bold = true },
    NeoTreeSourceSelectorSeparatorInactive = { fg = "grey", bg = "statusline_bg" },
    NeoTreeSourceSelectorSeparatorActive = { fg = "pink", bg = "statusline_bg" },
  },

  -- Optional: define any new groups you want
  hl_add = {
    NeoTreeSourceSelectorGit = { fg = "green", bg = "statusline_bg", bold = true },
  },
}

-- M.nvdash = { load_on_startup = true }
-- M.ui = {
--       tabufline = {
--          lazyload = false
--      }
-- }

return M
