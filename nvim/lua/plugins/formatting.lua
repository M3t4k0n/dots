return {
  {
    "stevearc/conform.nvim",

    event = "BufWritePre",

    config = function()
      require("conform").setup({

        formatters_by_ft = {

          lua = {
            "stylua",
          },

          python = {
            "ruff_format",
          },

          rust = {
            "rustfmt",
          },

          go = {
            "gofmt",
          },

          javascript = {
            "prettier",
          },

          typescript = {
            "prettier",
          },

          javascriptreact = {
            "prettier",
          },

          typescriptreact = {
            "prettier",
          },

          c = {
            "clang_format",
          },

          cpp = {
            "clang_format",
          },

          java = {
            "google-java-format",
          },

          json = {
            "prettier",
          },

          toml = {
            "taplo",
          },

          markdown = {
            "prettier",
          },

          yaml = {
            "prettier",
          },

          html = {
            "prettier",
          },

          css = {
            "prettier",
          },
        },


        format_on_save = {
          timeout_ms = 500,
          lsp_fallback = true,
        },

      })
    end,
  },
}
