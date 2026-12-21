return {
	"neovim/nvim-lspconfig",
	config = function()
		local lang_servers = {
			"tsc",
			"pyright",
			"bashls",
			"lua_ls",
			"cssls",
			"eslint",
			"html",
			"phpantom_lsp"
		}

		-- CONFIGS

		vim.lsp.config("html", {
			filetypes = { "html", "javascriptreact", "typescriptreact", "php" },
			--filetypes = { "html" },
		})

		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					diagnostics = {
						globals = { "vim" }
					}
				}
			}
		})

		vim.lsp.enable(lang_servers)

		--vim.api.nvim_create_autocmd('LspAttach', {
		--	group = vim.api.nvim_create_augroup('my.lsp', {}),
		--	callback = function(ev)
		--		local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))

		--		if client:supports_method('textDocument/completion') then
		--			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
		--			vim.keymap.set("i", "<C-space>", vim.lsp.completion.get, { desc = "trigger autocompletion" })
		--		end
		--	end
		--})
	end,
}
