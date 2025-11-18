-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "blossom_light",
  transparency = false,
  theme_toggle = { "blossom_light", "blossom_light" },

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

    -- Diff lines
    NeogitDiffAdd = { fg = "white", bg = "#1a3d2e" },
    NeogitDiffDelete = { fg = "white", bg = "#4a1f1f" },
    NeogitDiffContext = { fg = "light_grey" },

    -- Diff lines when highlighted
    NeogitDiffAddHighlight = { fg = "white", bg = "#1f4f3a", bold = true },
    NeogitDiffDeleteHighlight = { fg = "white", bg = "#5f2f2f", bold = true },
    NeogitDiffContextHighlight = { fg = "white", bg = "one_bg" },

    -- Hunk headers
    NeogitHunkHeader = { fg = "blue", bg = "one_bg2", bold = true },
    NeogitHunkHeaderHighlight = { fg = "blue", bg = "one_bg3", bold = true },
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
