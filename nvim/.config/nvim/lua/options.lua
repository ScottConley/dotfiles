vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true

vim.o.number = true
vim.o.relativenumber = true
vim.o.scrolloff = 11
vim.o.mouse = 'a'
vim.o.showmode = false

vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)

vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.smartindent = true

vim.o.wrap = true
vim.o.linebreak = true
vim.o.breakindent = true
vim.o.colorcolumn = '89'

vim.o.breakindent = true
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = 'yes'
vim.o.updatetime = 250
vim.o.timeoutlen = 300
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.inccommand = 'split'
vim.o.cursorline = true
vim.o.confirm = true

vim.api.nvim_create_autocmd('FileType', {
    pattern = '*',
    callback = function() vim.opt_local.formatoptions:append 'r' end,
})

vim.api.nvim_create_autocmd('FileType', {
    pattern = 'lua',
    callback = function(args) vim.treesitter.stop(args.buf) end,
})
