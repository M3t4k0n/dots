return {
	{
		"windwp/nvim-autopairs",

		event = "InsertEnter",

		config = function()
			require("nvim-autopairs").setup()
		end,
	},

	{
		"kylechui/nvim-surround",

		version = "*",

		event = "VeryLazy",

		config = function()
			require("nvim-surround").setup()
		end,
	},

	{
		"numToStr/Comment.nvim",

		config = function()
			require("Comment").setup()
		end,
	},

	{
		"gbprod/substitute.nvim",

		config = function()
			require("substitute").setup()

			vim.keymap.set("n", "s", require("substitute").operator, {
				desc = "Substitute",
			})

			vim.keymap.set("n", "ss", require("substitute").line, {
				desc = "Substitute line",
			})
		end,
	},

	{
		"szw/vim-maximizer",

		keys = {
			{
				"<leader>m",
				"<cmd>MaximizerToggle<CR>",
				desc = "Maximize window",
			},
		},
	},
}
