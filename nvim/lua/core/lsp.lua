local M = {}

function M.toggle_inlay_hints()
	local enabled = vim.lsp.inlay_hint.is_enabled()

	vim.lsp.inlay_hint.enable(not enabled)

	if enabled then
		vim.notify("Inlay hints disabled")
	else
		vim.notify("Inlay hints enabled")
	end
end

return M
