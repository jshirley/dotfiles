require("config.jshirley.fzf")

vim.opt.clipboard:append { 'unnamedplus' }
require("oil").setup()

-- Duplicate a line and comment out the first line
vim.keymap.set('n', 'yc', 'yy<cmd>normal gcc<CR>p')

vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

vim.keymap.set('n', '<leader>sv', 'source $MYVIMRC<CR>', { desc = "Source vimrc" })

vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<CR>')
