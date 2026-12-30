return {

    -- 1. Catppuccin Mocha theme
    {
        'catppuccin/nvim',
        name = 'catppuccin',
        priority = 1000,
        config = function()
            require('catppuccin').setup {
                flavour = 'mocha',
                transparent_background = true,
                custom_highlights = function(colors)
                    return {
                        -- Very subtle lavender-tinted background (easier on the eyes than solid #b4befe)
                        ColorColumn = { bg = '#2d2c3c' },
                        -- Rainbow column colors for csvview.nvim
                        CsvViewCol0 = { fg = colors.red },
                        CsvViewCol1 = { fg = colors.peach },
                        CsvViewCol2 = { fg = colors.yellow },
                        CsvViewCol3 = { fg = colors.green },
                        CsvViewCol4 = { fg = colors.teal },
                        CsvViewCol5 = { fg = colors.sky },
                        CsvViewCol6 = { fg = colors.blue },
                        CsvViewCol7 = { fg = colors.mauve },
                        CsvViewCol8 = { fg = colors.pink },
                    }
                end,
                styles = {
                    comments = { 'italic' },
                    conditionals = { 'italic' },
                    keywords = { 'italic' },
                    functions = { 'italic' },
                    loops = { 'italic' },
                },
                integrations = {
                    rainbow_delimiters = true,
                    treesitter = true,
                    mason = true,
                    gitsigns = true,
                },
            }
            vim.cmd.colorscheme 'catppuccin'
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
                    enabled = true,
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
                    handler = function()
                        require('neo-tree.command').execute {
                            action = 'close',
                        }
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
        lazy = false,
        build = ':TSUpdate',
        config = function()
            require('nvim-treesitter').install {
                'python',
                'comment',
                'css',
                'csv',
                'html',
                'vim',
                'vimdoc',
                'bash',
                'json',
            }
            vim.api.nvim_create_autocmd('FileType', {
                pattern = { 'python', 'css', 'csv', 'html', 'vim', 'bash', 'json' },
                callback = function() vim.treesitter.start() end,
            })
        end,
    },

    -- Telescope (Fuzzy Finder)
    {
        'nvim-telescope/telescope.nvim',
        dependencies = { 'nvim-lua/plenary.nvim' },
        keys = {
            { '<leader>ff', '<cmd>Telescope find_files<cr>', desc = 'Search Files' },
            { '<leader>fg', '<cmd>Telescope live_grep<cr>', desc = 'Search by Grep' },
            { '<leader><leader>', '<cmd>Telescope buffers<cr>', desc = 'Find Buffers' },
            {
                '<leader>/',
                '<cmd>Telescope current_buffer_fuzzy_find<cr>',
                desc = 'Search Current File',
            },
            { '<leader>fk', '<cmd>Telescope keymaps<cr>', desc = 'Search Keymaps' },
        },
        opts = {
            defaults = {
                mappings = {
                    i = {
                        ['<C-j>'] = 'move_selection_next',
                        ['<C-k>'] = 'move_selection_previous',
                    },
                    n = {
                        ['j'] = 'move_selection_next',
                        ['k'] = 'move_selection_previous',
                        ['q'] = 'close',
                    },
                },
            },
        },
    },

    -- LSP + Mason + Autocomplete (blink.cmp)
    {
        'neovim/nvim-lspconfig',
        dependencies = {
            {
                'mason-org/mason.nvim',
                opts = {},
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
            require('mason-tool-installer').setup { ensure_installed = ensure_installed }

            require('mason-lspconfig').setup {
                handlers = {
                    function(server_name)
                        local server = servers[server_name] or {}
                        server.capabilities =
                            require('blink.cmp').get_lsp_capabilities(server.capabilities)
                        require('lspconfig')[server_name].setup(server)
                    end,
                },
            }
        end,
    },

    -- Automcomplete Engine
    {
        'saghen/blink.cmp',
        branch = 'v1',
        opts = {
            fuzzy = { implementation = 'lua' },
            signature = { enabled = true },
            keymap = {
                preset = 'super-tab',
                ['<C-j>'] = { 'select_next', 'fallback' },
                ['<C-k>'] = { 'select_prev', 'fallback' },
            },
            sources = {
                default = {
                    'lsp',
                    'path',
                    'snippets',
                    'buffer',
                },
            },
        },
    },

    -- Git Gutter Signs & Inline Blame
    {
        'lewis6991/gitsigns.nvim',
        opts = {
            current_line_blame = true,
            signs = {
                add = { text = '▎' },
                change = { text = '▎' },
                delete = { text = '' },
                topdelete = { text = '' },
                changedelete = { text = '▎' },
                untracked = { text = '┆' },
            },
        },
    },

    -- Popup to help with keybinds
    {
        'folke/which-key.nvim',
        event = 'VimEnter',
        opts = {
            delay = 0, -- Popup appears immediately when you press <leader>
            icons = {
                mappings = true,
            },
            spec = {
                { '<leader>s', group = '[S]earch / [S]plit' },
                { '<leader>b', group = '[B]uffer' },
                { '<leader>c', group = '[C]ode' },
                { '<leader>d', group = '[D]ocument' },
                { '<leader>r', group = '[R]un / [R]ename' },
                { '<leader>w', group = '[W]orkspace / Save' },
                { '<leader>t', group = '[T]oggle' },
                { '<leader>f', group = '[F]ind' },
                { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
            },
        },
    },

    -- Auto file formatting
    {
        'stevearc/conform.nvim',
        event = { 'BufWritePre' },
        cmd = { 'ConformInfo' },
        keys = {
            {
                '<leader>cf',
                function() require('conform').format { async = true, lsp_format = 'fallback' } end,
                mode = '',
                desc = 'Format buffer',
            },
        },
        opts = {
            formatters_by_ft = {
                lua = { 'stylua' },
                python = { 'ruff_format' },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_format = 'fallback',
            },
        },
    },

    -- Bufferline to visually see buffers as tabs
    {
        'akinsho/bufferline.nvim',
        version = '*',
        dependencies = {
            'nvim-tree/nvim-web-devicons',
            'catppuccin',
        },
        config = function()
            require('bufferline').setup {
                highlights = require('catppuccin.special.bufferline').get_theme(),
                options = {
                    diagnostics = 'nvim_lsp',
                    separator_style = 'slant',
                    always_show_bufferline = false, -- Hides the bar when only 1 file is open
                    custom_filter = function(buf_number)
                        return vim.bo[buf_number].buftype ~= 'terminal'
                    end,
                },
            }
        end,
    },

    -- Fixes "Undefined global 'vim'" and adds Neovim API autocomplete
    {
        'folke/lazydev.nvim',
        ft = 'lua',
        opts = {
            library = {
                { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
            },
        },
    },

    -- CSV Table Viewer with Catppuccin Rainbow Columns
    {
        'hat0uma/csvview.nvim',
        ft = { 'csv', 'tsv' },
        cmd = { 'CsvViewEnable', 'CsvViewDisable', 'CsvViewToggle' },
        keys = {
            { '<leader>tv', '<cmd>CsvViewToggle<cr>', desc = 'Toggle CSV View' },
        },
        opts = {
            parser = { comments = { '#', '//' } },
            view = {
                display_mode = 'border',
                sticky_header = { enabled = true },
            },
            keymaps = {
                textobject_field_inner = { 'if', mode = { 'o', 'x' } },
                textobject_field_outer = { 'af', mode = { 'o', 'x' } },
                jump_next_field_end = { '<Tab>', mode = { 'n', 'v' } },
                jump_prev_field_end = { '<S-Tab>', mode = { 'n', 'v' } },
                jump_next_row = { '<Enter>', mode = { 'n', 'v' } },
                jump_prev_row = { '<S-Enter>', mode = { 'n', 'v' } },
            },
        },
        config = function(_, opts)
            require('csvview').setup(opts)
            vim.api.nvim_create_autocmd('FileType', {
                pattern = { 'csv', 'tsv' },
                callback = function() vim.cmd 'CsvViewEnable' end,
            })
        end,
    },
}
