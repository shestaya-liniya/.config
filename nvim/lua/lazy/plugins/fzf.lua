return {
	"ibhagwan/fzf-lua",
	---@module "fzf-lua"
	---@type fzf-lua.Config|{}
	---@diagnostic disable: missing-fields
	opts = {},
	---@diagnostic enable: missing-fields
	config = function()
		local Fzf = require("fzf-lua")

		vim.keymap.set("n", "<leader>ff", function() Fzf.files() end)
		vim.keymap.set("n", "<leader>fg", function() Fzf.live_grep() end)
		vim.keymap.set("n", "<leader>fo", function() Fzf.oldfiles() end)
		vim.keymap.set("n", "<leader>fb", function() Fzf.buffers() end)

		Fzf.setup({ defaults = { file_icons = false } })
	end
}
