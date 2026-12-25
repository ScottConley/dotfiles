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
map('n', '<leader>r', '<cmd>w | botright 12split | terminal python %<CR>', { desc = 'Run current python file' })

-- Exit terminal with Esc
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Move focus between splits with Ctrl + hjkl
map('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
map('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
map('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
map('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Cycle through open buffers
map('n', '<S-h>', '<cmd>BufferLineCyclePrev<CR>', { desc = 'Previous buffer' })
map('n', '<S-l>', '<cmd>BufferLineCycleNext<CR>', { desc = 'Next buffer' })

-- Close buffers
map('n', '<leader>bd', '<cmd>bdelete<CR>', { desc = 'Close current buffer' })
map('n', '<leader>bo', '<cmd>BufferLineCloseOthers<CR>', { desc = 'Close other buffers' })

-- Easy window splitting
map('n', '<leader>sv', '<cmd>vsplit<CR>', { desc = 'Split window vertically' })
map('n', '<leader>sh', '<cmd>split<CR>', { desc = 'Split window horizontally' })

-- Keep cursor centered when scrolling or searching
map('n', '<C-d>', '<C-d>zz', { desc = 'Scroll down and center' })
map('n', '<C-u>', '<C-u>zz', { desc = 'Scroll up and center' })
map('n', 'n', 'nzzzv', { desc = 'Next search result centered' })
map('n', 'N', 'Nzzzv', { desc = 'Previous search result centered' })

-- Move highlighted lines up/down in Visual mode
map('v', 'J', ":m '>+1<CR>gv=gv", { desc = 'Move selection down' })
map('v', 'K', ":m '<-2<CR>gv=gv", { desc = 'Move selection up' })

-- Stay in Visual mode when indenting/outdenting blocks
map('v', '<', '<gv', { desc = 'Indent left and reselect' })
map('v', '>', '>gv', { desc = 'Indent right and reselect' })

-- Paste over selected text without losing your yanked register
map('x', '<leader>p', '"_dP', { desc = 'Paste without overwriting register' })

-- Show full error/warning message under cursor
map('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Show line diagnostic' })

-- Toggle file explorer (if using neo-tree from Kickstart)
map('n', '\\', '<cmd>Neotree reveal<CR>', { desc = 'Toggle file explorer' })

-- Resize window splits with Ctrl + Arrow keys
map('n', '<C-Up>', '<cmd>resize +2<CR>', { desc = 'Increase window height' })
map('n', '<C-Down>', '<cmd>resize -2<CR>', { desc = 'Decrease window height' })
map('n', '<C-Left>', '<cmd>vertical resize -2<CR>', { desc = 'Decrease window width' })
map('n', '<C-Right>', '<cmd>vertical resize +2<CR>', { desc = 'Increase window width' })

-- Equalize all split sizes
map('n', '<leader>se', '<C-w>=', { desc = 'Equalize split sizes' })
