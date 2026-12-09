local M = {}

-- create html tag
M.html_tag = function()
    vim.cmd([[ normal! bi<lywea></pa>F> ]])
	vim.cmd("startinsert")
end

vim.keymap.set("n", "<leader>mt", M.html_tag)
