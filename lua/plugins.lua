-- Set Theme color
vim.cmd.colorscheme("tokyonight")

-- Telescope
local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Help Tags" })
vim.keymap.set("n", "<leader>ft", builtin.treesitter, { desc = "List functions" })

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "sh", "c", "python", },
    callback = function() 
        local ok = pcall(vim.treesitter.start)

        if not ok then
            vim.notify("Unable to start treesitter for ".. vim.bo.filetype)
        else
            vim.wo.foldmethod = "expr"
            vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
            vim.wo.foldlevel = 99 -- To automatically unfold all the level
        end

    end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function()
      vim.hl.hl_op( {
        higroup = 'IncSearch',
        timeout = 150,
      })        
    end,
})

