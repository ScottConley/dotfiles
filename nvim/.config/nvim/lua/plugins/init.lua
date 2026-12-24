return {

    -- 1. Catppuccin Mocha theme
    {
        'catppuccin/nvim',
        name = 'catppuccin',
        priority = 1000,
        config = function()
            require('catppuccin').setup({
                flavor = 'mocha',
                transparent_background = true,
                integration = {
                    rainbow_delimiters = true,
                    treesitter = true,
                    mason = true,
                    gitsigns = true,
                },
            })
            vim.cmd.colorscheme('catppuccin')
        end,
    },

    -- File Explorer sidebar
    {
        'nvim-neo-tree/neo-tree.nvim',
        branch = 'v3.x',
        dependencies = {
            'nvim-lua/plenary.nvim',
            'nvim-tree/nvim-web-devicons',
            'munifTanjim/nui.nvim',
        },
        keys = {
            { '<leader>n', '<cmd>Neotree toggle<cr>', desc = 'Toggle File Tree' },
            { '<leader>fe', '<cmd>Neotree focus<cr>', desc = 'Focus File Tree' },
        },
        opts = {
            close_if_last_window = true,
            window = {
                width = 30,
            },
            filesystem = {
                follow_current_file = {
                    enabled = true
                },
                use_libuv_file_watcher = true,
                filtered_items = {
                    visible = true, -- shows dotfiles
                    hide_dotfiles = false,
                    hide_by_name = {
                        '__pycache__',
                        '.git',
                        '.venv',
                    },
                },
            },
            event_handlers = {
                {
                    event = 'file_opened',
                    handler = function ()
                        require('neo-tree.command').execute({
                            action = 'close'
                        })
                    end,
                },
            },
        },
    },

    -- StatusLine
    {
        'nvim-lualine/lualine.nvim',
        dependencies = {
            'nvim-tree/nvim-web-devicons',
            'catppuccin/nvim',
        },
        opts = {
            options = {
                theme = 'catppuccin-mocha',
                section_separators = { left = '', right = '' },
                component_separators = { left = '', right = '' },
            },
        },
    },

    -- Rainbow Delimiters & Auto-Pairs
    { 'HiPhish/rainbow-delimiters.nvim' },
    { 'windwp/nvim-autopairs', event = 'InsertEnter', opts = {} },

    -- Treesitter
    {
        'nvim-treesitter/nvim-treesitter',
        build = ':TSUpdate',
        opts = {
            ensure_installed = {
                'python',
                'css',
                'html',
                'lua',
                'vim',
                'vimdoc',
                'bash',
                'json',
            },
            auto_install = true,
            highlight = { enable = true },
            indent = { enable = true },
        },
    },

    -- Telescope (Fuzzy Finder)
    {
        'nvim-telescope/telescope.nvim',
        dependencies = { 'nvim-lua/plenary.nvim' },
        keys = {
            { '<leader>ff', '<cmd>Telescope find_files<cr>', desc = 'Search Files' },
            { '<leader>fg', '<cmd>Telescope live_grep<cr>', desc = 'Search by Grep' },
            { '<leader><leader>', '<cmd>Telescope buffers<cr>', desc = 'Find Buffers' },
        },
    },

    -- LSP + Mason + Autocomplete (blink.cmp)
    {
        'neovim/nvim-lspconfig',
        dependencies = {
            {
                'mason-org/mason.nvim',
                opts = {}
            },
            'mason-org/mason-lspconfig.nvim',
            'WhoIsSethDaniel/mason-tool-installer.nvim',
            'saghen/blink.cmp',
        },
        config = function()
            local servers = {
                pyright = {},
                ruff = {},
                cssls = {},
                lua_ls = {},
            }

            local ensure_installed = vim.tbl_keys(servers)
            require('mason-tool-installer').setup({ ensure_installed = ensure_installed })

            require('mason-lspconfig').setup({
                handlers = {
                    function(server_name)
                        local server = servers[server_name] or {}
                        server.capabilities = require('blink.cmp').get_lsp_capabilities(server.capabilities)
                        require('lspconfig')[server_name].setup(server)
                    end,
                },
            })
        end,
    },

    -- Automcomplete Engine
    {
        'saghen/blink.cmp',
        branch = 'v1',
        opts = {
            fuzzy = { implementation = 'lua' },
            keymap = { preset = 'default' },
            sources = { default = {
                'lsp',
                'path',
                'snippets',
                'buffer'
            }},
        },
    },

    -- Git Gutter Signs & Inline Blame
    {
        'lewis6991/gitsigns.nvim',
        opts = {
            current_line_blame = true,
            signs = {
                add          = { text = '▎' },
                change       = { text = '▎' },
                delete       = { text = '' },
                topdelete    = { text = '' },
                changedelete = { text = '▎' },
                untracked    = { text = '┆' },
            },
        },
    },
}
