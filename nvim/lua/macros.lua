local function contains(array, value)
    for _, v in ipairs(array) do
        if v == value then
            return true
        end
    end

    return false
end

-- create html tag
local function html_tag()
    vim.cmd([[normal! bi<lywea></pa>F>l]])
	vim.cmd("startinsert")
end

-- create php tag
local function php_tag()
	vim.cmd('execute "normal! bi<?\\<Esc>o?>\\<Esc>O\\<Tab>"')
	vim.cmd("startinsert!")
end

local function get_snippet()
	local word = vim.fn.expand("<cword>")
	local filetype = vim.bo.filetype

	if word == "php" then
		php_tag()

	elseif contains({"html", "php"}, filetype) then
		html_tag()

	else
		print("No snippet found")
	end
end

vim.keymap.set("n", "<C-k>", get_snippet)
