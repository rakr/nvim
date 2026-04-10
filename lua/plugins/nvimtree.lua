return {
  {
    "nvim-tree/nvim-tree.lua",
    enabled = true,
    init = function()
      -- Persist manual resizes of the nvim-tree window.
      --
      -- Background: nvim-tree tracks its width internally in
      -- `view_state.Active.width`. Dragging the split with the mouse / `<C-w>>`
      -- changes the real window width but not that internal value, so the next
      -- time nvim-tree redraws (e.g. when you open a file) it snaps back to
      -- the configured `view.width`. The fix is to observe WinResized on the
      -- tree window and write the new width into that internal state.
      --
      -- NOTE: the public `api.tree.resize` is broken in the installed
      -- version (calls a non-existent `view.configure_width`), so we reach
      -- into `nvim-tree.view.resize(size)` directly — it does exactly what
      -- we need: sets `view_state.Active.width = size` at view.lua:289.
      vim.api.nvim_create_autocmd("WinResized", {
        group = vim.api.nvim_create_augroup("NvimTreePersistWidth", { clear = true }),
        callback = function()
          local ok, view = pcall(require, "nvim-tree.view")
          if not ok then return end
          for _, win in ipairs(vim.v.event.windows or {}) do
            if vim.api.nvim_win_is_valid(win) then
              local buf = vim.api.nvim_win_get_buf(win)
              if vim.bo[buf].filetype == "NvimTree" then
                view.resize(vim.api.nvim_win_get_width(win))
              end
            end
          end
        end,
      })
    end,
  },
}
