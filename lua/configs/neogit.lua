local colors = require("base46").get_theme_tb "base_30"

require("neogit").setup {
  -- Kind of window to open
  -- Options: "tab", "split", "vsplit", "floating", "auto"
  kind = "split",

  -- Customize signs in the status buffer
  signs = {
    -- { CLOSED, OPENED }
    hunk = { "", "" },
    item = { "▸", "▾" },
    section = { "▸", "▾" },
  },

  -- Enable/disable integrations
  integrations = {
    -- If you install diffview.nvim, set this to true
    diffview = true,
    -- Telescope integration for refs, remotes, etc.
    telescope = true,
  },

  -- Customize sections shown in Neogit buffer
  sections = {
    -- Sections are shown in this order
    untracked = {
      folded = false, -- Start expanded
      hidden = false,
    },
    unstaged = {
      folded = false,
      hidden = false,
    },
    staged = {
      folded = false,
      hidden = false,
    },
    stashes = {
      folded = true, -- Start collapsed
      hidden = false,
    },
    unpulled_upstream = {
      folded = true,
      hidden = false,
    },
    unmerged_upstream = {
      folded = false,
      hidden = false,
    },
    unpulled_pushRemote = {
      folded = true,
      hidden = false,
    },
    unmerged_pushRemote = {
      folded = false,
      hidden = false,
    },
    recent = {
      folded = true,
      hidden = false,
    },
    rebase = {
      folded = true,
      hidden = false,
    },
  },

  -- Customize the commit editor
  commit_editor = {
    kind = "auto", -- "tab", "split", "vsplit", "floating", "auto"
    show_staged_diff = true, -- Show staged diff in commit editor
  },

  -- Customize commit select view
  commit_select_view = {
    kind = "tab",
  },

  -- Customize commit view
  commit_view = {
    kind = "vsplit",
    verify_commit = vim.fn.executable "gpg" == 1, -- Only if you use GPG signing
  },

  -- Customize log view
  log_view = {
    kind = "tab",
  },

  -- Customize rebase editor
  rebase_editor = {
    kind = "auto",
  },

  -- Customize reflog view
  reflog_view = {
    kind = "tab",
  },

  -- Customize merge editor
  merge_editor = {
    kind = "auto",
  },

  -- Customize tag editor
  tag_editor = {
    kind = "auto",
  },

  -- Customize preview buffer
  preview_buffer = {
    kind = "floating", -- "tab", "split", "vsplit", "floating"
  },

  -- Customize popup
  popup = {
    kind = "split", -- "tab", "split", "vsplit", "floating"
  },

  -- Remember window settings
  remember_settings = true,

  -- Automatically show console when command takes longer than this (ms)
  auto_show_console = true,

  -- Notification level (1-5, higher = fewer notifications)
  notification_icon = "󰊢",

  -- Auto refresh when files change
  auto_refresh = true,

  -- Sort branches by recency
  sort_branches = "-committerdate",

  -- Telescope integration settings (if you use telescope)
  telescope_sorter = function()
    local ok, telescope = pcall(require, "telescope")
    if ok and telescope.extensions.fzf then
      return telescope.extensions.fzf.native_fzf_sorter()
    end
  end,

  -- Use default highlighting or integrate with your theme
  use_default_keybindings = true,

  -- Disable line numbers in neogit buffers
  disable_line_numbers = true,

  -- Enable built-in command completion for commit messages
  disable_commit_confirmation = false,

  -- Disable insert mode when opening commit editor
  disable_insert_on_commit = "auto", -- true, false, "auto"

  highlight = {
    italic = false,
    bold = true,
    underline = false,

    bg0 = colors.black,
    bg1 = colors.darker_black,
    bg2 = colors.one_bg,
    bg3 = colors.one_bg2,

    grey = colors.grey,
    white = colors.white,

    red = colors.red,
    bg_red = colors.statusline_bg,
    line_red = colors.statusline_bg,

    orange = colors.orange,
    bg_orange = colors.statusline_bg,

    yellow = colors.yellow,
    bg_yellow = colors.statusline_bg,

    green = colors.green,
    bg_green = colors.statusline_bg,
    line_green = colors.statusline_bg,

    cyan = colors.cyan,
    bg_cyan = colors.statusline_bg,

    blue = colors.blue,
    bg_blue = colors.statusline_bg,

    purple = colors.purple,
    bg_purple = colors.statusline_bg,
    md_purple = colors.purple,
  },
}
