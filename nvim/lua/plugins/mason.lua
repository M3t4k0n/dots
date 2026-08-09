return {
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    config = function()
      require("mason").setup()
    end,
  },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = {
      "williamboman/mason.nvim",
      "neovim/nvim-lspconfig",
    },

    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "lua_ls",
          "pyright",
          "ruff",
          "rust_analyzer",
          "gopls",
          "ts_ls",
          "clangd",
          "jdtls",
          "html",
          "cssls",
          "jsonls",
          "yamlls",
          "taplo",
          "ansiblels",
          "marksman",
        },
      })
    end,
  },
}
