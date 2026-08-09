return {
	{
		"akinsho/bufferline.nvim",

		event = "VeryLazy",

		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},

		opts = {
			options = {
				mode = "buffers",

				numbers = "none",

				close_command = "bdelete! %d",
				right_mouse_command = "bdelete! %d",
				left_mouse_command = "buffer %d",
				middle_mouse_command = nil,

				indicator = {
					style = "icon",
				},

				buffer_close_icon = "󰅖",
				modified_icon = "●",
				close_icon = "",

				left_trunc_marker = "",
				right_trunc_marker = "",

				max_name_length = 18,
				max_prefix_length = 15,
				tab_size = 18,

				show_buffer_close_icons = false,
				show_close_icon = false,

				separator_style = "slant",

				diagnostics = "nvim_lsp",

				diagnostics_indicator = function(_, _, diagnostics_dict)
					local s = " "
					for _, count in pairs(diagnostics_dict) do
						s = s .. count
					end
					return s
				end,

				offsets = {
					{
						filetype = "NvimTree",
						text = "File Explorer",
						highlight = "Directory",
						separator = true,
					},
				},
			},

			highlights = {
				fill = {
					bg = "NONE",
				},

				background = {
					bg = "NONE",
				},

				buffer_selected = {
					bg = "#313244", -- Catppuccin surface0
					fg = "#cdd6f4",
					bold = true,
				},

				indicator_selected = {
					fg = "#89b4fa",
				},

				separator_selected = {
					fg = "#89b4fa",
				},
			},
		},
	},
}
