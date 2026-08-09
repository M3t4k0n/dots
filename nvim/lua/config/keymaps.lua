local map = vim.keymap.set

local opts = {
	noremap = true,
	silent = true,
}

-- save
map("n", "<leader>w", "<cmd>w<CR>", {
	desc = "Save file",
})

-- quit
map("n", "<leader>q", "<cmd>q<CR>", {
	desc = "Quit window",
})

-- clear search
map("n", "<Esc>", "<cmd>noh<CR>", opts)

-- better movement
map("n", "<C-d>", "<C-d>zz", opts)
map("n", "<C-u>", "<C-u>zz", opts)

-- move lines
map("n", "<A-j>", ":m .+1<CR>==", opts)
map("n", "<A-k>", ":m .-2<CR>==", opts)

map("v", "<A-j>", ":m '>+1<CR>gv=gv", opts)
map("v", "<A-k>", ":m '<-2<CR>gv=gv", opts)

-- open terminal
map("n", "<leader>tt", "<cmd>terminal<CR>", {
	desc = "Open terminal",
})

-- buffers

map("n", "<leader>bn", "<cmd>bnext<CR>", {
	desc = "Next buffer",
})

map("n", "<leader>bp", "<cmd>bprevious<CR>", {
	desc = "Previous buffer",
})

map("n", "<leader>bd", "<cmd>bdelete<CR>", {
	desc = "Delete buffer",
})

map("n", "<leader>ba", "<cmd>%bdelete|edit #|bdelete #<CR>", {
	desc = "Delete other buffers",
})

-- quick buffer switching

map("n", "<S-h>", "<cmd>bprevious<CR>", {
	desc = "Previous buffer",
})

map("n", "<S-l>", "<cmd>bnext<CR>", {
	desc = "Next buffer",
})

-- split vertical summon telescope buffer
vim.keymap.set("n", "<leader>bv", function()
	vim.cmd("vsplit")
	require("telescope.builtin").find_files()
end, { desc = "Vertical split with file picker" })

-- Windows / Splits

map("n", "<leader>wv", "<cmd>vsplit<CR>", {
	desc = "Vertical split",
})

map("n", "<leader>ws", "<cmd>split<CR>", {
	desc = "Horizontal split",
})

map("n", "<leader>wx", "<cmd>close<CR>", {
	desc = "Close window",
})

map("n", "<leader>wo", "<cmd>only<CR>", {
	desc = "Close other windows",
})

map("n", "<C-h>", "<C-w>h", {
	desc = "Left window",
})

map("n", "<C-j>", "<C-w>j", {
	desc = "Lower window",
})

map("n", "<C-k>", "<C-w>k", {
	desc = "Upper window",
})

map("n", "<C-l>", "<C-w>l", {
	desc = "Right window",
})

-- format
map("n", "<leader>cf", function()
	require("conform").format({
		async = true,
		lsp_fallback = true,
	})
end, opts)
