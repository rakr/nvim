local options = {
  -- Enable hotkeys if you want (disabled by default)
  enable_hotkeys = false,

  -- Integrated terminal settings
  terminal = "integrated", -- or "overseer" if you install that plugin

  -- Default org indicator
  default_org_indicator = "󰄬",
}

-- require("sf").setup(options)
--
-- -- IMPORTANT: Only set keymaps AFTER setup is complete
-- -- Wait until VimEnter to ensure sf.nvim is fully loaded
-- vim.api.nvim_create_autocmd("VimEnter", {
--   callback = function()
--     local sf = require "sf"
--
--     -- Target org management
--     vim.keymap.set("n", "<leader>ss", sf.set_target_org, { desc = "SF: Set target org" })
--     vim.keymap.set("n", "<leader>sg", sf.set_global_target_org, { desc = "SF: Set global target org" })
--
--     -- File operations
--     vim.keymap.set("n", "<leader>sp", sf.push, { desc = "SF: Push file to org" })
--     vim.keymap.set("n", "<leader>sr", sf.retrieve, { desc = "SF: Retrieve file from org" })
--
--     -- Testing
--     vim.keymap.set("n", "<leader>st", sf.run_current_test, { desc = "SF: Run current test" })
--     vim.keymap.set("n", "<leader>sT", sf.run_all_tests_in_this_file, { desc = "SF: Run all tests in file" })
--
--     -- Terminal
--     vim.keymap.set("n", "<leader>sc", sf.cancel, { desc = "SF: Cancel current operation" })
--     vim.keymap.set("n", "<leader>so", sf.toggle_term, { desc = "SF: Toggle terminal" })
--
--     -- Org info
--     vim.keymap.set("n", "<leader>si", sf.fetch_org_info, { desc = "SF: Fetch org info" })
--   end,
-- })
