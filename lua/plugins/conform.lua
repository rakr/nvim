return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" }, -- Load before saving
  cmd = { "ConformInfo" }, -- Also load on :ConformInfo command
  opts = function()
    return require "configs.conform"
  end,
}
