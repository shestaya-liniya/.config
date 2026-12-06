local opt = vim.opt

vim.cmd.syntax("off")
vim.cmd.colorscheme("quiet")
vim.cmd.packadd("nohlsearch")

-- OPTIONS
opt.relativenumber = true
opt.number = true
opt.termguicolors = true

opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.indentexpr = ""
opt.autoindent = true

opt.wrap = false

vim.opt.completeopt = { "menu", "menuone", "noselect" }

opt.undofile = true

vim.diagnostic.config({
	virtual_text = {
		enabled = true,
	},
	underline = true,
})

opt.ignorecase = true

-- execute .nvim.lua in project
vim.o.exrc = true

-- VISUAL
vim.api.nvim_set_hl(0, "Normal", {
	bg = "none",
})
vim.api.nvim_set_hl(0, "StatusLine", {
    ctermfg = 8,
    ctermbg = 15,
})

opt.statuscolumn = "%=%l  " -- line number and two spaces after as margin
opt.guicursor = "a:block"
opt.numberwidth = 1

vim.g.netrw_banner = 0
