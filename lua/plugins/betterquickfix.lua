return {
  "kevinhwang91/nvim-bqf",
  ft = "qf",
  opts = {
    auto_enable = true,
    auto_resize_height = true, -- Resize quickfix window height automatically
    preview = {
      win_height = 12,
      win_vheight = 12,
      delay_syntax = 80,
      border = "rounded",
      show_title = true,
      ---@diagnostic disable-next-line: unused-local
      should_preview_cb = function(bufnr, qwinid)
        local ret = true
        local bufname = vim.api.nvim_buf_get_name(bufnr)
        local fsize = vim.fn.getfsize(bufname)
        if fsize > 100 * 1024 then
          -- Skip preview for files larger than 100KB
          ret = false
        elseif bufname:match "^fugitive://" then
          -- Skip fugitive buffers
          ret = false
        end
        return ret
      end,
    },
    func_map = {
      -- Preview navigation
      pscrollup = "<C-u>",
      pscrolldown = "<C-d>",
      -- Filter quickfix
      filter = "zn",
      filterr = "zN",
      -- Navigation
      ptogglemode = "zp",
      stoggleup = "<Tab>",
      stoggledown = "<S-Tab>",
    },
  },
}
