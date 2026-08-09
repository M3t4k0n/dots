return {
	{
		"neovim/nvim-lspconfig",

		config = function()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()
			local servers = {
				lua_ls = {},
				pyright = {},

				rust_analyzer = {},

				gopls = {},

				ts_ls = {},

				clangd = {},

				jdtls = {},

				html = {},
				cssls = {},

				jsonls = {},
				yamlls = {},

				taplo = {},

				ansiblels = {},

				marksman = {},
			}

			for name, config in pairs(servers) do
				config.capabilities = capabilities
				vim.lsp.config(name, config)
				vim.lsp.enable(name)
			end

			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(args)
					local map = function(mode, lhs, rhs, desc)
						vim.keymap.set(mode, lhs, rhs, {
							buffer = args.buf,
							silent = true,
							desc = desc,
						})
					end

					-- Navigation
					map("n", "gd", vim.lsp.buf.definition, "Go to definition")

					map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")

					map("n", "gr", vim.lsp.buf.references, "Find references")

					map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")

					map("n", "K", vim.lsp.buf.hover, "Hover documentation")

					-- Actions
					map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")

					map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")

					-- Formatting
					map("n", "<leader>cf", function()
						vim.lsp.buf.format({
							async = true,
						})
					end, "Format")

					-- Inlay hints toggle
					map("n", "<leader>uh", function()
						if vim.lsp.inlay_hint.is_enabled({
							bufnr = args.buf,
						}) then
							vim.lsp.inlay_hint.enable(false, {
								bufnr = args.buf,
							})

							vim.notify("Inlay hints disabled")
						else
							vim.lsp.inlay_hint.enable(true, {
								bufnr = args.buf,
							})

							vim.notify("Inlay hints enabled")
						end
					end, "Toggle inlay hints")

					-- Enable inlay hints automatically when supported
					if vim.lsp.inlay_hint then
						vim.lsp.inlay_hint.enable(true, {
							bufnr = args.buf,
						})
					end
				end,
			})
		end,
	},
}
