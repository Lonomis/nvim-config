vim.g.mapleader =   " "

vim.opt.number = true				-- line numbers
vim.opt.relativenumber = true		-- count lines up and down from the cursor
vim.opt.tabstop = 4					-- a tab shows as 4 spaces
vim.opt.shiftwidth = 4				-- >> and << move 4 spaces
vim.opt.expandtab = true			-- Tab key types spaces
vim.opt.ignorecase = true			-- search ignore case...
vim.opt.smartcase = true			-- ...unless you type a capital

vim.keymap.set("n", "<leader>w", "<cmd>w<CR>", { desc = "Save file" })
vim.keymap.set("n", "<leader>s", "<cmd>so<CR>", { desc = "Source file" })
vim.keymap.set("n", "<leader>h", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move between splits (left)" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move between splits (down)" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move between splits (up)" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move between splits (right)" })
vim.keymap.set("n", "<leader>q", "ZZ", { desc = "Exit" })
vim.keymap.set("n", "<leader>|", "<cmd>vs<CR>", { desc = "Split screen vertically" })
vim.keymap.set("n", "<leader>_", "<cmd>sp<CR>", { desc = "Split screen horizontally" })
