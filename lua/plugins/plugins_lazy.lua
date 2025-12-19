return {
    -- colorscheme
 ---  {
 ---      "catppuccin/nvim",
 ---      name = "catppuccin",
 ---      lazy = false,
 ---      priority = 1000,

 ---  },

{
  'projekt0n/github-nvim-theme',
  name = 'github-theme',
  lazy = false, -- make sure we load this during startup if it is your main colorscheme
  priority = 1000, -- make sure to load this before all the other start plugins

},


    -- file browser
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
           "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        },
        opts = {
            window = {
                position = "left",
      },
               },
        cmd = "Neotree",
     },


    -- lualine
    {
        "nvim-lualine/lualine.nvim",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        opts = {},
        event = "VeryLazy",
    },
    
    
      -- tabline
    {
        "kdheepak/tabline.nvim",
        opts = {},
        event = "BufWinEnter",
    },
    
      -- nvim-treesitter
    {
        "nvim-treesitter/nvim-treesitter",
        event = { "BufRead", "BufNewFile", "InsertEnter" },
        build = ":TSUpdate",
        config = function()
            local configs = require("nvim-treesitter.configs")
            configs.setup({
                ensure_installed = {
                    "bash",
                    "comment",
                    "c",
                    "css",
                    "csv",
                    "html",
                    "javascript",
                    "json",
                    "lua",
                    "markdown",
                    "markdown_inline",
                    "python",
                    "r",
                    "rnoweb",
                    "rust",
                    "sql",
                    "ssh_config",
                    "tmux",
                    "vim",
                    "xml",
                    "yaml",
                    "vimdoc",
                },
                sync_install = false,
                auto_install = true,
                highlight = { enable = true },
                indent = { enable = true },
            })
        end,
    },
     
    --- render-markdown
    {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter'}, -- if you use the mini.nvim suite
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.icons' }, -- if you use standalone mini plugins
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {
      render_modes = true
    },
    },
    
    -- telescope
    {
        'nvim-telescope/telescope.nvim', tag = '0.1.8',
          dependencies = { 'nvim-lua/plenary.nvim' }
    },
    
    --auto pair
    {
        'windwp/nvim-autopairs',
        event = "InsertEnter",
        config = true
        -- use opts = {} for passing setup options
        -- this is equivalent to setup({}) function
    },
    
    -- noice
    {
        "folke/noice.nvim",
        event = "VeryLazy",
         opts = {
            routes = {
                {
                    filter = { event = "msg_show", find = "E486: Pattern not found: .*" },
                    opts = { skip = true },
                },
            },
            lsp = {
                -- override markdown rendering so that **cmp** and other plugins use **Treesitter**
                override = {
                    ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
                    ["vim.lsp.util.stylize_markdown"] = true,
                    ["cmp.entry.get_documentation"] = true, -- requires hrsh7th/nvim-cmp
                },
            },
        },
    },


   -- indentscope
    {
    "echasnovski/mini.indentscope",
    opts = {
        symbol = "▏",
    },
    event = "BufRead",
  },



    
    --- nvim-tree /nvim-web-devicons 
      {
        "nvim-tree/nvim-web-devicons",
      },
    
      --- norcalli /nvim-colorizer.lua 
      {
        "norcalli/nvim-colorizer.lua",
      },

  --- zen-mode
  {
    "folke/zen-mode.nvim",
    cmd = "ZenMode",
    keys = {
      { "<leader>z", "<cmd>ZenMode<CR>", desc = "Zen Mode" },
    },
    opts = {
      window = {
        width = 0.6, -- ウィンドウ幅を画面の50%に設定j
        options = {
          signcolumn = "no",       -- サインカラムを非表示
          number = true,          -- 行番号を非表示
          relativenumber = false,  -- 相対行番号を非表示
          cursorline = false,      -- カーソルラインを非表示
          cursorcolumn = false,    -- カーソルカラムを非表示
          foldcolumn = "0",        -- 折りたたみカラムを非表示
          list = false,            -- 不可視文字を非表示
        },
      },
      plugins = {
        -- プラグイン固有の設定
        gitsigns = { enabled = false },  -- gitsignsを無効化
        tmux = { enabled = false },      -- tmux統合を無効化
        kitty = {
          enabled = false,
          font = "+4", -- フォントサイズを増加
        },
        alacritty = {
          enabled = false,
          font = "+4", -- フォントサイズを増加
        },
      },
      -- zen modeに入る/出るときのコールバック
      on_open = function()
        vim.cmd('setlocal wrap') -- 長い行を折り返す
      end,
      on_close = function()
        vim.cmd('setlocal nowrap') -- 折り返しを無効化
      end,
    },
  },

}
