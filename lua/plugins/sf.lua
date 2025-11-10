return {
  "xixiaofinland/sf.nvim",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "ibhagwan/fzf-lua",
  },
  ft = { "apex", "soql", "sosl" },
  config = function()
    -- Setup sf.nvim first
    require("sf").setup {
      enable_hotkeys = false,
      terminal = "integrated",
      default_org_indicator = "󰄬",
    }

    local sf = require "sf"

    -- Target org management
    --
    -- vim.keymap.set("n", "<leader>ss", sf.set_target_org, { desc = "SF: Set target org" })
    -- vim.keymap.set("n", "<leader>sg", sf.set_global_target_org, { desc = "SF: Set global target org" })
    --
    -- -- File operations
    -- vim.keymap.set("n", "<leader>sp", sf.push, { desc = "SF: Push file to org" })
    -- vim.keymap.set("n", "<leader>sr", sf.retrieve, { desc = "SF: Retrieve file from org" })
    --
    -- -- Testing
    -- vim.keymap.set("n", "<leader>st", sf.run_current_test, { desc = "SF: Run current test" })
    -- vim.keymap.set("n", "<leader>sT", sf.run_all_tests_in_this_file, { desc = "SF: Run all tests in file" })
    --
    -- -- Terminal
    -- vim.keymap.set("n", "<leader>sc", sf.cancel, { desc = "SF: Cancel current operation" })
    -- vim.keymap.set("n", "<leader>so", sf.toggle_term, { desc = "SF: Toggle terminal" })
    --
    -- -- Org info
    -- vim.keymap.set("n", "<leader>sf", sf.fetch_org_list, { desc = "SF: Fetch orgs info" })

    -- Common hotkeys for all files;
    vim.keymap.set("n", "<leader>ss", sf.set_target_org, { desc = "set target_org current workspace" })
    vim.keymap.set("n", "<leader>sS", sf.set_global_target_org, { desc = "set global target_org" })
    vim.keymap.set("n", "<leader>sf", sf.fetch_org_list, { desc = "fetch orgs info" })
    vim.keymap.set("n", "<leader>ml", sf.list_md_to_retrieve, { desc = "metadata listing" })
    vim.keymap.set("n", "<leader>mtl", sf.list_md_type_to_retrieve, { desc = "metadata-type listing" })
    vim.keymap.set("n", "<leader><leader>", sf.toggle_term, { desc = "terminal toggle" })
    vim.keymap.set("n", "<C-c>", sf.cancel, { desc = "cancel running command" })
    vim.keymap.set("n", "<leader>s-", sf.go_to_sf_root, { desc = "cd into root" })
    vim.keymap.set("n", "<leader>ct", sf.create_ctags, { desc = "create ctag file in project root" })
    vim.keymap.set("n", "<leader>ft", sf.create_and_list_ctags, { desc = "fzf list updated ctags" })
    vim.keymap.set("n", "<leader>so", sf.org_open, { desc = "open target_org" })

    -- Hotkeys for metadata files only;
    if vim.tbl_contains(vim.g.sf.hotkeys_in_filetypes, vim.bo.filetype) then
      vim.keymap.set("n", "<leader>sO", sf.org_open_current_file, { desc = "open file in target_org" })
      vim.keymap.set("n", "<leader>sd", sf.diff_in_target_org, { desc = "diff in target_org" })
      vim.keymap.set("n", "<leader>sD", sf.diff_in_org, { desc = "diff in org..." })
      vim.keymap.set("n", "<leader>ma", sf.retrieve_apex_under_cursor, { desc = "apex under cursor retrieve" })
      vim.keymap.set("n", "<leader>sp", sf.save_and_push, { desc = "push current file" })
      vim.keymap.set("n", "<leader>sr", sf.retrieve, { desc = "retrieve current file" })
      vim.keymap.set(
        "n",
        "<leader>sR",
        sf.rename_apex_class_remote_and_local,
        { desc = "rename current apex from org and local" }
      )
      vim.keymap.set(
        "n",
        "<leader>sX",
        sf.delete_current_apex_remote_and_local,
        { desc = "delete current apex from org and local" }
      )

      vim.keymap.set("x", "<leader>sq", sf.run_highlighted_soql, { buffer = true, desc = "SOQL run highlighted text" })

      vim.keymap.set("n", "<leader>ta", sf.run_all_tests_in_this_file, { desc = "test all in this file" })
      vim.keymap.set(
        "n",
        "<leader>tA",
        sf.run_all_tests_in_this_file_with_coverage,
        { desc = "test all with coverage info" }
      )
      vim.keymap.set("n", "<leader>tt", sf.run_current_test, { desc = "test this under cursor" })
      vim.keymap.set(
        "n",
        "<leader>tT",
        sf.run_current_test_with_coverage,
        { desc = "test this under cursor with coverage info" }
      )
      vim.keymap.set("n", "<leader>to", sf.open_test_select, { desc = "open test select buf" })
      vim.keymap.set("n", "\\s", sf.toggle_sign, { desc = "toggle signs for code coverage" })
      vim.keymap.set("n", "<leader>tr", sf.repeat_last_tests, { desc = "repeat last test" })
      vim.keymap.set("n", "<leader>cc", sf.copy_apex_name, { desc = "copy apex name" })
      vim.keymap.set("n", "<leader>cc", sf.copy_apex_name, { desc = "copy apex name" })
      vim.keymap.set("n", "[v", sf.uncovered_jump_backward, { desc = "jump to previous uncovered sign icon line" })
      vim.keymap.set("n", "]v", sf.uncovered_jump_forward, { desc = "jump to next uncovered sign icon line" })
    end
  end,
}
