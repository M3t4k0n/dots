return {
	{
		"j-hui/fidget.nvim",

		event = "LspAttach",

		opts = {
			notification = {
				window = {
					winblend = 0,
					border = "rounded",
				},
			},

			progress = {
				display = {
					done_icon = "✓",
					progress_icon = {
						pattern = "dots",
					},
				},
			},
		},
	},
}
