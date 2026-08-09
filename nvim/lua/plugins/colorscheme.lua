return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		lazy = false,

		config = function()
			require("catppuccin").setup({
				flavour = "mocha",

				transparent_background = true,

				float = {
					transparent = true,
					solid = false,
				},

				integrations = {
					treesitter = true,

					telescope = {
						enabled = true,
					},

					nvimtree = true,
					which_key = true,
					mason = true,
					gitsigns = true,

					native_lsp = {
						enabled = true,
					},

					lualine = {
						enabled = true,
					},
					bufferline = {
						enabled = true,
					},
				},
			})

			vim.cmd.colorscheme("catppuccin")
		end,
	},
}
