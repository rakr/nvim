return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" }, -- Add event trigger
    config = function()
      require "configs.lspconfig"
    end,
  },

  { "nvim-telescope/telescope-symbols.nvim" },

  --  test new blink
  { import = "nvchad.blink.lazyspec" },
}
