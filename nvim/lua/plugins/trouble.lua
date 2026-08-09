return {
  {
    "folke/trouble.nvim",

    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },

    opts = {},

    keys = {

      {
        "<leader>d",
        "<cmd>Trouble diagnostics toggle<CR>",
        desc = "Diagnostics",
      },

      {
        "<leader>l",
        "<cmd>Trouble loclist toggle<CR>",
        desc = "Location list",
      },

    },
  },


  {
    "folke/todo-comments.nvim",

    dependencies = {
      "nvim-lua/plenary.nvim",
    },

    config = function()
      require("todo-comments").setup()
    end,
  },
}
