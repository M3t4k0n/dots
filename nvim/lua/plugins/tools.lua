return {
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",

		dependencies = {
			"williamboman/mason.nvim",
		},

		config = function()
			require("mason-tool-installer").setup({
				ensure_installed = {
					-- formatters
					"stylua",
					"ruff",
					"prettier",
					"clang-format",
					"google-java-format",
					"taplo",

					-- linters
					"eslint_d",
					"markdownlint",
					"yamllint",
				},

				auto_update = false,
				run_on_start = true,
			})
		end,
	},
}
