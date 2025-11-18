require("neo-tree").setup {
  close_if_last_window = true, -- Auto-close when it's the last window
  sources = { "filesystem", "buffers", "git_status" },
  source_selector = {
    winbar = true, -- or statusline = true for older versions
    content_layout = "center",
    tabs_layout = "equal",
    show_separatoron_edge = false,
  },
  filesystem = {
    follow_current_file = { enabled = true }, -- Highlight current file
    filtered_items = { hide_dotfiles = false, hide_gitignored = false },
  },
  indent = {
    indent_size = 1,
    padding = 1,
    with_markers = true,
    indent_marker = ".", -- │",
    with_expanders = true,
    expander_collapsed = " ",
    expander_expanded = " ",
  },
  default_component_configs = {
    git_status = {
      symbols = {
        added = "A",
        modified = "M",
        deleted = "D",
        renamed = "R",
        untracked = "?",
        ignored = "I",
        unstaged = "•",
        staged = "✓",
        conflict = "×",
      },
    },
  },
}

-- Apply highlight overrides from chadrc using base46
vim.schedule(function()
  local chadrc = require "chadrc"
  if chadrc.base46 and chadrc.base46.hl_override then
    for hl_group, hl_values in pairs(chadrc.base46.hl_override) do
      if hl_group:match "NeoTree" then
        -- Resolve base46 color palette names to actual colors
        local resolved_hl = {}
        for key, val in pairs(hl_values) do
          if type(val) == "string" and not val:match "^#" then
            -- Try to get the color from base46 palette
            local colors = require("base46").get_theme_tb "base_30"
            resolved_hl[key] = colors[val] or val
          else
            resolved_hl[key] = val
          end
        end
        vim.api.nvim_set_hl(0, hl_group, resolved_hl)
      end
    end
  end
end)
