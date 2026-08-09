return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",

    config = function()
      require("nvim-treesitter").setup()

      local languages = {
        "lua",
        "python",
        "rust",
        "go",
        "javascript",
        "typescript",
        "tsx",
        "c",
        "cpp",
        "java",
        "html",
        "css",
        "json",
        "toml",
        "markdown",
        "yaml",
        "bash",
        "vim",
        "vimdoc",
        "query",
      }

      require("nvim-treesitter").install(languages)

      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
  },

  {
    "windwp/nvim-ts-autotag",
    event = "InsertEnter",
    config = function()
      require("nvim-ts-autotag").setup()
    end,
  },
}
