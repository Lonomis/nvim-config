vim.lsp.config("clangd", {
    cmd = { "clangd" },
    filetypes = { "c" },
})

vim.lsp.enable("clangd")
vim.diagnostic.config({ virtual_text = true })

vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show error on the small windows" })
