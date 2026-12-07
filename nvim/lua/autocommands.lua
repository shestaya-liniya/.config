-- disable treesitter indent
vim.api.nvim_create_autocmd("FileType", {
	callback = function()
		vim.bo.indentexpr = ""
	end,
})

