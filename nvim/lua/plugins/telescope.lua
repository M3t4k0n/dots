return {
	{
		"nvim-telescope/telescope.nvim",

		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
		},

		keys = {

			{
				"<leader>ff",
				function()
					require("telescope.builtin").find_files()
				end,
				desc = "Find files",
			},

			{
				"<leader>fg",
				function()
					require("telescope.builtin").live_grep()
				end,
				desc = "Live grep",
			},

			{
				"<leader>fb",
				function()
					require("telescope.builtin").buffers()
				end,
				desc = "Find buffers",
			},

			{
				"<leader>fh",
				function()
					require("telescope.builtin").help_tags()
				end,
				desc = "Help",
			},

			{
				"<leader>fr",
				function()
					require("telescope.builtin").oldfiles()
				end,
				desc = "Recent files",
			},
		},

		config = function()
			require("telescope").setup({

				defaults = {
					-- preview = {
					--  treesitter = false,
					-- },

					file_ignore_patterns = {
						"node_modules",
						".git/",
						"target/",
						"build/",
					},

					layout_strategy = "horizontal",

					layout_config = {
						prompt_position = "top",
					},

					sorting_strategy = "ascending",
				},
			})
		end,
	},
}
