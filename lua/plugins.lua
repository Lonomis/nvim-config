-- Set Theme color
vim.cmd.colorscheme("tokyonight")

-- Telescope
local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Help Tags" })

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "sh", "c" },
    callback = function() vim.treesitter.start() end,
})
