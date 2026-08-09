return {
  {
    "rmagatti/auto-session",

    config = function()
      require("auto-session").setup({

        auto_restore_enabled = false,

        auto_session_suppress_dirs = {
          "~/",
          "~/Downloads",
        },

      })


      vim.keymap.set(
        "n",
        "<leader>qs",
        "<cmd>SessionRestore<CR>",
        {
          desc = "Restore session",
        }
      )


      vim.keymap.set(
        "n",
        "<leader>qd",
        "<cmd>SessionDelete<CR>",
        {
          desc = "Delete session",
        }
      )
    end,
  },
}
