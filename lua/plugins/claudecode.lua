return {
  "coder/claudecode.nvim",
  dependencies = {
    { "folke/snacks.nvim", opts = { terminal = {} } },
  },
  lazy = false,
  config = function()
    require("claudecode").setup {
      terminal = {
        provider = "snacks",
        show_native_term_exit_tip = false,
      },
    }

    vim.keymap.set("n", "<leader>ac", "<cmd>ClaudeCode<cr>", { desc = "Toggle Claude Code" })
    vim.keymap.set("n", "<leader>af", "<cmd>ClaudeCodeFocus<cr>", { desc = "Focus Claude Code" })
    vim.keymap.set("v", "<leader>as", "<cmd>ClaudeCodeSend<cr>", { desc = "Send selection to Claude" })
    vim.keymap.set("n", "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", { desc = "Accept diff" })
    vim.keymap.set("n", "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", { desc = "Reject diff" })
  end,
}
