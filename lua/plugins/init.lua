return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" }, -- Add event trigger
    config = function()
      require "configs.lspconfig"
    end,
  },

  --  test new blink
  { import = "nvchad.blink.lazyspec" },
}
