return {
  "nvim-treesitter/nvim-treesitter-textobjects",
  branch = "main",
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  event = { "BufReadPost", "BufNewFile" },
  init = function()
    -- Disable built-in ftplugin mappings to avoid conflicts.
    vim.g.no_plugin_maps = true
  end,
  config = function()
    require("nvim-treesitter-textobjects").setup {
      select = {
        lookahead = true,
      },
      move = {
        set_jumps = true,
      },
    }

    local select = require "nvim-treesitter-textobjects.select"
    local move = require "nvim-treesitter-textobjects.move"

    -- Select
    local sel = function(query)
      return function() select.select_textobject(query, "textobjects") end
    end
    vim.keymap.set({ "x", "o" }, "af", sel "@function.outer")
    vim.keymap.set({ "x", "o" }, "if", sel "@function.inner")
    vim.keymap.set({ "x", "o" }, "ac", sel "@class.outer")
    vim.keymap.set({ "x", "o" }, "ic", sel "@class.inner")
    vim.keymap.set({ "x", "o" }, "aa", sel "@parameter.outer")
    vim.keymap.set({ "x", "o" }, "ia", sel "@parameter.inner")

    -- Move
    local goto_fn = function(fn, query)
      return function() fn(query, "textobjects") end
    end
    vim.keymap.set({ "n", "x", "o" }, "]f", goto_fn(move.goto_next_start, "@function.outer"))
    vim.keymap.set({ "n", "x", "o" }, "]c", goto_fn(move.goto_next_start, "@class.outer"))
    vim.keymap.set({ "n", "x", "o" }, "]F", goto_fn(move.goto_next_end, "@function.outer"))
    vim.keymap.set({ "n", "x", "o" }, "]C", goto_fn(move.goto_next_end, "@class.outer"))
    vim.keymap.set({ "n", "x", "o" }, "[f", goto_fn(move.goto_previous_start, "@function.outer"))
    vim.keymap.set({ "n", "x", "o" }, "[c", goto_fn(move.goto_previous_start, "@class.outer"))
    vim.keymap.set({ "n", "x", "o" }, "[F", goto_fn(move.goto_previous_end, "@function.outer"))
    vim.keymap.set({ "n", "x", "o" }, "[C", goto_fn(move.goto_previous_end, "@class.outer"))
  end,
}
