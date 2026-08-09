return {
	{
		"nvim-lualine/lualine.nvim",

		dependencies = {
			"nvim-tree/nvim-web-devicons",
			"catppuccin/nvim",
		},

		config = function()
			local catppuccin_theme =
				dofile(vim.fn.stdpath("data") .. "/lazy/catppuccin/lua/lualine/themes/catppuccin-mocha.lua")

			require("lualine").setup({
				options = {
					theme = catppuccin_theme,
					globalstatus = true,
				},
			})
		end,
	},
	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		config = function()
			require("bufferline").setup()
		end,
	},

	{
		"folke/which-key.nvim",

		event = "VeryLazy",

		config = function()
			local wk = require("which-key")

			wk.setup()

			wk.add({

				{
					"<leader>f",
					group = "Find",
				},

				{
					"<leader>g",
					group = "Git",
				},

				{
					"<leader>d",
					group = "Diagnostics",
				},

				{
					"<leader>q",
					group = "Session",
				},

				{
					"<leader>c",
					group = "Code",
				},
			})
		end,
	},
	{
		"stevearc/dressing.nvim",
		event = "VeryLazy",
		config = function()
			require("dressing").setup()
		end,
	},
}
