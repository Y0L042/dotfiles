-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`


-- Define a custom command `E` that maps to `Explore`
vim.api.nvim_create_user_command('E', 'Explore', {})

local function PopulateLocationList()
    vim.diagnostic.setloclist({ open = true })
    vim.cmd("botright 10lopen")
    vim.cmd("wincmd J")
end
vim.keymap.set('n', '<leader>l', PopulateLocationList, { noremap = true, silent = true })

-- Copy the absolute path of the current buffer's file to the system clipboard
vim.keymap.set('n', '<leader>cd', function()
    local path = vim.fn.expand('%:p')
    if path == '' then
        vim.notify('Buffer has no file path', vim.log.levels.WARN)
        return
    end
    vim.fn.setreg('+', path)
    vim.fn.setreg('"', path)
    vim.notify('Copied: ' .. path)
end, { desc = 'Copy current buffer file path' })