vim.api.nvim_create_autocmd("BufNewFile", {
    pattern = "*.html",
    command = "0r ~/.config/nvim/skeletons/index.html",
})
