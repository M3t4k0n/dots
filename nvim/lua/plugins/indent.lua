return {
	{
		"echasnovski/mini.indentscope",

		event = "BufReadPre",

		config = function()
			require("mini.indentscope").setup({
				symbol = "│",

				options = {
					try_as_border = true,
				},

				draw = {
					delay = 50,
					animation = require("mini.indentscope").gen_animation.none(),
				},
			})
		end,
	},
}
