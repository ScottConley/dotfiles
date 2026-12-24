local map = vim.keymap.set

-- Exit insert mode with 'jk'
map('i', 'jk', '<Esc>', { desc = 'Exit insert mode' })
map('i', 'JK', '<Esc>', { desc = 'Exit insert mode' })

-- Clear search highlights with Esc
map('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear search highlights' })

-- Quick save & exit
map('n', '<leader>w', '<cmd>w<CR>', { desc = 'Save file' })
map('n', '<leader>q', '<cmd>q<CR>', { desc = 'Quit window' })

-- Run current python file in a bottom split (<leader>r)
map('n', '<leader>r', '<cmd>w | split | terminal python %<CR>', { desc = 'Run current python file' })

-- Exit terminal with Esc
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
