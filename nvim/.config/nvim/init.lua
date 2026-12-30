-- ============================================================
-- SECTION 1: OPTIONS
-- Core Neovim settings, leaders, options
-- ============================================================

require 'options'
require 'keybinds'

-- Keep standard CSS Treesitter colors on Waybar/Wofi files while muting false web-CSS LSP errors
vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('MuteGtkCssDiagnostics', { clear = true }),
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        local file = vim.api.nvim_buf_get_name(args.buf)
        if client and client.name == 'cssls' and (file:find 'waybar' or file:find 'wofi') then
            vim.diagnostic.enable(false, { bufnr = args.buf })
        end
    end,
})

local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    vim.fn.system {
        'git',
        'clone',
        '--filter=blob:none',
        '--branch=stable',
        'https://github.com/folke/lazy.nvim.git',
        lazypath,
    }
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup {
    spec = { { import = 'plugins' } },
    checker = { enabled = false },
}

vim.opt.rtp:prepend(vim.fn.stdpath 'data' .. '/site')
