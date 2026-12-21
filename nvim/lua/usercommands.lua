vim.api.nvim_create_user_command(
	"G",
	function()
		vim.cmd("term lazygit")
		vim.cmd("startinsert")
	end,
	{}
)
