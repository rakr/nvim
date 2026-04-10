return {
  "3rd/image.nvim",
  rocks = { "magick" },
  event = "VeryLazy",
  opts = {
    backend = "kitty",
    processor = "magick_rock",
    integrations = {
      markdown = {
        enabled = true,
        clear_in_insert_mode = true,
        only_render_image_at_cursor = false,
      },
    },
    max_width = 100,
    max_height = 30,
    max_height_window_percentage = 40,
    max_width_window_percentage = 70,
    tmux_show_only_in_active_window = true,
  },
  config = function(_, opts)
    require("image").setup(opts)

    local preview = require "configs.telescope_image_preview"
    require("telescope").setup {
      defaults = {
        buffer_previewer_maker = preview.buffer_previewer_maker,
        file_previewer = preview.file_previewer,
      },
    }
  end,
}
