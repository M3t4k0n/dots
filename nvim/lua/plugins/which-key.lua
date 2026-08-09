return {
	{
		"folke/which-key.nvim",

		event = "VeryLazy",

		opts = {
			preset = "modern",

			delay = 300,

			spec = {
				{
					"<leader>w",
					group = "Write / Window",
				},

				{
					"<leader>q",
					group = "Quit",
				},

				{
					"<leader>f",
					group = "Find",
				},

				{
					"<leader>b",
					group = "Buffers",
				},

				{
					"<leader>g",
					group = "Git",
				},

				{
					"<leader>l",
					group = "LSP",
				},

				{
					"<leader>t",
					group = "Terminal / Toggle",
				},

				{
					"<leader>u",
					group = "UI",
				},

				{
					"<leader>c",
					group = "Code",
				},
			},
		},
	},
}
