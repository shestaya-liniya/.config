vim.g.mapleader = " "

vim.keymap.set("n", "<leader>w", vim.cmd.write)
vim.keymap.set("n", "<leader>e", vim.cmd.Ex)

-- indent after paste
vim.keymap.set("n", "<leader>]", "`[V`]>")
vim.keymap.set("n", "<leader>[", "`[V`]<")

vim.keymap.set("n", "<leader>d", function()
	vim.diagnostic.open_float(0, { scope = "cursor" })
end)

--vim.keymap.set("n", "<leader>l", function()
--	vim.lsp.buf.format({ bufnr = 0 })
--end, { desc = "Lint" })

-- macos default mappings (emacs)
vim.keymap.set("i", "<C-b>", "<Left>")
vim.keymap.set("i", "<C-f>", "<Right>")
vim.keymap.set("i", "<C-p>", "<Up>")
vim.keymap.set("i", "<C-n>", "<Down>")

-- LSP
vim.keymap.set("n", "<leader>ld", vim.lsp.buf.definition)
vim.keymap.set("n", "<leader>lD", vim.lsp.buf.declaration)
vim.keymap.set("n", "<leader>la", vim.lsp.buf.code_action)
vim.keymap.set("n", "<leader>lr", vim.lsp.buf.rename)
