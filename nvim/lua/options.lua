local opt = vim.opt

-- OPTIONS

-- disable predefined indentation rules
vim.cmd("filetype indent off")
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4

opt.completeopt = { "menu", "menuone", "noselect" }
opt.wrap = false
opt.undofile = true
opt.ignorecase = true

vim.diagnostic.config({
	virtual_text = {
		enabled = true,
	},
	underline = true,
})

-- execute .nvim.lua in project
vim.o.exrc = true

-- VISUAL
opt.relativenumber = true
opt.number = true
opt.termguicolors = true

-- vim.cmd.packadd("nohlsearch")

opt.statuscolumn = "%=%l  " -- line number and two spaces after as margin
opt.guicursor = "a:block"
opt.numberwidth = 1

vim.g.netrw_banner = 0
