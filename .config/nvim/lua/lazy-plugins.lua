--  To check the current status of your plugins, run
--    :Lazy
-- You can press `?` in this menu for help. Use `:q` to close the window

--  To update plugins you can run
--    :Lazy update
--
-- NOTE: Plugins can also be added by using a table,
-- with the first argument being the link and the following
-- keys can be used to configure plugin behavior/loading/etc.
--
-- Use `opts = {}` to force a plugin to be loaded.
--
-- NOTE: Plugins can be added with a link (or for a github repo: 'owner/repo' link).
-- modular approach: using `require 'path/name'` will
require('lazy').setup({
  -- Plugins with little to no configuration

  'tpope/vim-sleuth', -- Detect tabstop and shiftwidth automatically

  { -- Adds git related signs to the gutter, as well as utilities for managing changes
    'lewis6991/gitsigns.nvim',
    opts = {
      -- See `:help gitsigns` to understand what the configuration keys do
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
        untracked    = { text = '┆' },
      }
    },
  },

  -- Colorscheme: Dracula
  {
    "Mofiqul/dracula.nvim",
    opts = {
      -- overrides = function(colors)
      --   return { -- doesnt work
      --     BlinkCmpGhostText = { fg = "#F1FA8C", bg = "#A4FFFF"},
      --     BlinkCmpGhostText = { bg = colors.yellow, fg = colors.blue},
      --   }
      -- end
    },
    config = function()
      -- Set the color scheme
      vim.cmd.colorscheme("dracula")
      vim.cmd("hi link BlinkCmpGhostText Comment")
      -- color 
      -- #fab387
      -- vim.api.nvim_set_hl(0, "CopilotSuggestion", { fg = "#83a598", italic = true, force = true })
      -- vim.api.nvim_set_hl(0, "CopilotSuggestion", { fg = "#fab387", italic = true, force = true })
    end,
  },
  -- Which key
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      -- your configuration comes here
      -- or leave it empty to use the default settings
      -- refer to the configuration section below
    },
    keys = {
      {
        "<leader>?",
        function()
          require("which-key").show({ global = false })
        end,
        desc = "Buffer Local Keymaps (which-key)",
      },
    },
  },

  -- QoL - Mini & Snacks
  {
    "folke/snacks.nvim",
    --- @type snacks.Config
    opts = {
      -- Indent "snack" is enabled below:
      indent = {
        -- your indent configuration comes here
        -- or leave it empty to use the default settings
        -- refer to the configuration section below
        filter = function(buf)
          return vim.bo[buf].filetype ~= "markdown"
        end,
      }
    },
  },
  {
    'echasnovski/mini.nvim',
    version = false,
    dependencies = {
      "echasnovski/mini.pairs",
      "echasnovski/mini.indentscope"
    },
    config = function()
      require("mini.pairs").setup()
      require("mini.surround").setup()
      -- require("mini.indentscope").setup()
    end
  },

  -- Utilities 
  --
  {
    "catgoose/nvim-colorizer.lua",
    event = "BufReadPre",
    opts = { -- set to setup table
      filetypes = {
        "*",
        "!rust"
      },
    },
  },
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      -- your configuration comes here
      -- or leave it empty to use the default settings
      -- refer to the configuration section below
      colors = {
        error = { "#DC2626" },
        warning = {  "#FBBF24" },
        info = {  "#2563EB" },
        hint = {  "#10B981" },
        default = { "#7C3AED" },
        -- test = { "#FF00FF" },
        test = { "#FF440F" },
        -- error = { "DiagnosticError", "ErrorMsg", "#DC2626" },
        -- warning = { "DiagnosticWarn", "WarningMsg", "#FBBF24" },
        -- info = { "DiagnosticInfo", "#2563EB" },
        -- hint = { "DiagnosticHint", "#10B981" },
        -- default = { "Identifier", "#7C3AED" },
        -- test = { "Identifier", "#FF00FF" }
      },
    }
    -- PERF:
    -- OPTIMIZE:
    -- HACK:
    -- TODO:
    -- NOTE:
    -- FIX:
    -- WARNING:
    -- TEST:
  },

  -- Plugins with more configs, found at path below

  -- fzf-lua 
  require 'plugins/fzf',
  require 'plugins/oil',

  -- LSP, Completion etc.
  require 'plugins/lspconf',
  require 'plugins/cmp',

  -- Languages
  require 'plugins/vimtex',
  require'plugins/rust',
  require'plugins/typst',
  require'plugins/peek',
  -- LLM
  require'plugins/llm'
})

-- vim: ts=2 sts=2 sw=2 et

