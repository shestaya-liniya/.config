local opt = vim.opt

-- disable predefined indentation rules
vim.cmd("filetype indent off")

-- OPTIONS

-- disable predefined indentation rules
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4

--opt.wrap = false
opt.undofile = true
opt.ignorecase = true

opt.completeopt = { "menu", "menuone", "noselect" }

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

opt.statuscolumn = "%=%l  " -- line number and two spaces after as margin
opt.guicursor = "a:block"
opt.numberwidth = 1

vim.g.netrw_banner = 0
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
