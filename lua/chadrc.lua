---@diagnostic disable: missing-fields, assign-type-mismatch
-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

-- Detect macOS system appearance
local function is_dark_mode()
  local handle = io.popen "defaults read -g AppleInterfaceStyle 2>/dev/null"
  if handle then
    local result = handle:read "*a"
    handle:close()
    return result:match "Dark" ~= nil
  end
  return false
end

---@type ChadrcConfig
local M = {}

local dark_theme = "blossom_light"
local light_theme = "blossom_light"

M.base46 = {
  theme = is_dark_mode() and dark_theme or light_theme,
  transparency = false,
  theme_toggle = { dark_theme, light_theme },

  hl_override = {
    Comment = { italic = true },
    ["@comment"] = { italic = true },
    ["@keyword"] = { fg = "white" },
    ["@keyword.modifier"] = { fg = "base0E" },
    ["@markup.strong"] = { bold = true },
    ["@markup.heading"] = { bold = true },
    Type = { fg = "dark_purple" },
    NeoTreeNormal = { bg = "darker_black" },
    NeoTreeNormalNC = { bg = "darker_black" },
  },
  hl_add = {
    ["@attribute"] = { fg = "orange" },
    ["@keyword.modifier"] = { fg = "purple", bold = true },
    ["@keyword.soql"] = { fg = "base0A", bold = true },
    -- Neogit highlights
    -- Section headers
    NeogitChangeModified = { fg = "yellow", bold = true },
    NeogitSectionHeader = { fg = "blue", bold = true },
    NeogitUnstagedchanges = { fg = "orange", bold = true },
    NeogitStagedchanges = { fg = "green", bold = true },
    NeogitUntrackedfiles = { fg = "red", bold = true },

    -- File status labels (the "modified", "new file", etc. text)
    NeogitChangeAdded = { fg = "green", bold = true },
    NeogitChangeDeleted = { fg = "red", bold = true },
    NeogitChangeRenamed = { fg = "purple", bold = true },
    NeogitChangeUpdated = { fg = "cyan", bold = true },
    NeogitChangeNewFile = { fg = "vibrant_green", bold = true },

    -- Diff lines (light-theme friendly)
    NeogitDiffAdd = { fg = "#1a7f37", bg = "#dafbe1" },
    NeogitDiffDelete = { fg = "#cf222e", bg = "#ffebe9" },
    NeogitDiffContext = { fg = "light_grey" },

    -- Diff lines when highlighted
    NeogitDiffAddHighlight = { fg = "#1a7f37", bg = "#aceebb", bold = true },
    NeogitDiffDeleteHighlight = { fg = "#cf222e", bg = "#ffd7d5", bold = true },
    NeogitDiffContextHighlight = { bg = "one_bg" },

    -- Hunk headers
    NeogitHunkHeader = { fg = "blue", bg = "one_bg2", bold = true },
    NeogitHunkHeaderHighlight = { fg = "blue", bg = "one_bg3", bold = true },
  },
}

M.nvdash = {
  load_on_startup = false,
  header = {},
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
}
return M
