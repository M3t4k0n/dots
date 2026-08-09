return {
	{
		"b0o/incline.nvim",

		event = "VeryLazy",

		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},

		config = function()
			require("incline").setup({
				debounce_threshold = {
					falling = 50,
					rising = 10,
				},

				hide = {
					cursorline = "smart",
					focused_win = false,
					only_win = false,
				},

				highlight = {
					groups = {
						InclineNormal = {
							default = true,
							group = "NormalFloat",
						},

						InclineNormalNC = {
							default = true,
							group = "NormalFloat",
						},
					},
				},

				window = {
					placement = {
						horizontal = "right",
						vertical = "top",
					},

					margin = {
						horizontal = 1,
						vertical = 0,
					},

					padding = 0,

					width = "fit",

					winhighlight = {
						active = {
							EndOfBuffer = "None",
							Normal = "InclineNormal",
							Search = "None",
						},

						inactive = {
							EndOfBuffer = "None",
							Normal = "InclineNormalNC",
							Search = "None",
						},
					},
				},

				render = function(props)
					local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")

					if filename == "" then
						filename = "[No Name]"
					end

					local modified = vim.bo[props.buf].modified

					local icon, color = require("nvim-web-devicons").get_icon_color(filename)

					local result = {}

					-- active indicator
					if props.focused then
						table.insert(result, {
							" ",
							guifg = "#a6e3a1", -- Catppuccin green
						})
					end

					-- file icon
					if icon then
						table.insert(result, {
							icon .. " ",
							guifg = color,
						})
					end

					-- filename
					table.insert(result, {
						filename,
						gui = props.focused and "bold" or nil,
					})

					-- modified marker
					if modified then
						table.insert(result, {
							" ●",
							guifg = "#f9e2af", -- Catppuccin yellow
						})
					end

					return result
				end,
			})
		end,
	},
}
