return {
  --- Tree sitter
  -- old before the dev said no and left
  -- {
  --   "nvim-treesitter/nvim-treesitter",
  --   build = ":TSUpdate",
  --   branch = "main",
  --   lazy = false,
  --   -- config = function()
  --   -- local configs = require("nvim-treesitter.configs")
  --   config = function()
  --     require("nvim-treesitter.configs").setup({
  --       ensure_installed = {
  --         "c",
  --         "lua",
  --         "vim",
  --         "vimdoc",
  --         "rust",
  --         "python",
  --         "bash",
  --         "go",
  --         "dockerfile" },
  --       sync_install = false, --- Async installation
  --       auto_install = true, --- Alternative: Add the language to `ensure_installed` instead
  --       highlight = {
  --         enable = true,
  --       },
  --       indent = { enable = true },
  --       ignore_install = { "javascript" },
  --       -- modules = {}
  --     })
  --   end
  -- },
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
  },
  {
    "MeanderingProgrammer/treesitter-modules.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {
      ensure_installed = {
        "c", "lua", "vim", "vimdoc",
        "rust", "python", "bash", "go", "dockerfile",
        "markdown", "markdown_inline",
      },
      auto_install = true,
      highlight = { enable = true },
      indent = { enable = true },
      ignore_install = {},
    },
  },
  --
  --- LSP config
  { --- for .lua
    "folke/lazydev.nvim",
    ft = "lua", -- only load on lua files
    opts = {
      library = {
        -- See the configuration section for more details
        -- Load luvit types when the `vim.uv` word is found
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
  -- neoconf: to "manage global and project-local settings."
  {
    "folke/neoconf.nvim",
    priority = 1000,
    config = function()
      require("neoconf").setup()
    end
  },
  {
    -- Main LSP Configuration
    'neovim/nvim-lspconfig',
    dependencies = {
      -- Automatically install LSPs and related tools to stdpath for Neovim
      { 'williamboman/mason.nvim', config = true }, -- NOTE: Must be loaded before dependents
      'williamboman/mason-lspconfig.nvim',
      'WhoIsSethDaniel/mason-tool-installer.nvim',
      'saghen/blink.cmp',

      -- Useful status updates for LSP.
      -- NOTE: `opts = {}` is the same as calling `require('fidget').setup({})`
      { 'j-hui/fidget.nvim', opts = {} },

    },

    opts = {
      servers = {
        -- ... etc. See `:help lspconfig-all` for a list of all the pre-configured LSPs
        lua_ls = {
          -- capabilities = {},
          settings = {
            Lua = {
              -- completion = {
              --   callSnippet = 'Replace',
              -- },
              diagnostics = { disable = { 'missing-fields' } },
            },
          },
        },
        -- rust_analyzer = {
        --   -- settings = {
        --   --   ['rust-analyzer'] = {
        --   --     diagnostics = {
        --   --       enable = false;
        --   --     }
        --   --   }
        --   -- }
        -- },
        pyright = {
          settings = {
            -- pyright = {}
            python = {
              analysis = {
                diagnosticSeverityOverrides = {
                  -- Ignores e.g. `from lib import *`
                  reportWildcardImportFromLibrary = "none",
                  -- sometimes x.y is reported as being nonexisting
                  reportAttributeAccessIssue = "none",
                  -- obvious
                  -- reportUnusedImport = "none",
                  -- reportUnusedVariable = "none",
                  -- For the error: `is not a known attribute of "None"`
                  -- reportOptionalMemberAccess = "none",  -- x.method() where x: Foo | None
                  -- reportOptionalSubscript = "none",     -- x[0] where x might be None
                  -- reportOptionalCall = "none",          -- x() where x might be None
                  -- reportOptionalIterable = "none",      -- for i in x where x might be None
                  -- reportOptionalOperand = "none",       -- x + 1 where x might be None
                },
              },
            },
          },
        },
        gopls = {
          settings = {
            gopls = {
              buildFlags =  {"-tags=integration"}
            }
          }
        },
        expert = {},
        tinymist = {},
      },
    },
    config = function(_, opts)
      --  This function gets run when an LSP attaches to a particular buffer.
      --    That is to say, every time a new file is opened that is associated with
      --    an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
      --    function will be executed to configure the current buffer
      vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(event)
          --  Note:
          --  To jump back, press <C-t>.


          -- Buffer-local, so the maps only exist where an LSP is attached
          local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = desc })
          end

          -- FZF-Lua -- LSP keymaps
          map("n", "gd", require('fzf-lua').lsp_definitions, "[G]oto [D]efinition")
          -- Override Neovim's gr* defaults (:help lsp-defaults) with fzf-lua pickers.
          -- grn, gra, grx and gO stay as the built-in defaults.
          map("n", "grr", require('fzf-lua').lsp_references, "References")
          map("n", "gri", require('fzf-lua').lsp_implementations, "Implementation")
          map("n", "grt", require('fzf-lua').lsp_typedefs, "Type definition")
          -- Jump to the implementation of the word under your cursor.
          --  Useful when your language has ways of declaring types without an actual implementation.
          map("n", "<leader>gi", require('fzf-lua').lsp_implementations, "[G]oto [I]mplementation")
          map("n", "<leader>gt", require('fzf-lua').lsp_typedefs, "[G]oto [T]type defs")

          -- Fuzzy find all the symbols in your current document.
          --  Symbols are things like variables, functions, types, etc.
          map("n", "<leader>ss", require('fzf-lua').lsp_document_symbols, "[S]how Document [S]ymbols")
          -- Might change to sw or sws
          map("n", "<leader>sws", require('fzf-lua').lsp_workspace_symbols, "[S]how [W]orkspace [S]ymbols")
          map("n", "<leader>st", require('fzf-lua').treesitter, "[S]how [T]reesitter symbols")
          map("n", "<leader>sdd", require('fzf-lua').diagnostics_document, "Show Document [D]iagnostics")
          map("n", "<leader>sdw", require('fzf-lua').diagnostics_workspace, "Show [W]orkspace [D]iagnostics")
          map("n", "<leader>ca", require('fzf-lua').lsp_code_actions, "List [C]ode [A]ctions")
          -- omni search how does it work?
          map("n", "<leader>so", require('fzf-lua').lsp_finder, "Omni search")


          -- Rename the variable under your cursor.
          --  Most Language Servers support renaming across files, etc.
          map("n", "<leader>rn", vim.lsp.buf.rename, "[R]e[n]ame")

          -- WARN: This is not Goto Definition, this is Goto Declaration.
          --  For example, in C this would take you to the header.
          map("n", "<leader>gD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")

        end,
      })
      -- LSP servers and clients are able to communicate to each other what features they support.
      --  By default, Neovim doesn't support everything that is in the LSP specification.
      --  When you add nvim-cmp, luasnip, etc. Neovim now has *more* capabilities.
      --  So, we create new capabilities with nvim cmp, and then broadcast that to the servers.
      -- local capabilities = vim.lsp.protocol.make_client_capabilities()
      -- capabilities = vim.tbl_deep_extend('force', capabilities, require('cmp_nvim_lsp').default_capabilities())

      -- Enable the following language servers
      --  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
      --
      --  Add any additional override configuration in the following tables. Available keys are:
      --  - cmd (table): Override the default command used to start the server
      --  - filetypes (table): Override the default list of associated filetypes for the server
      --  - capabilities (table): Override fields in capabilities. Can be used to disable certain LSP features.
      --  - settings (table): Override the default settings passed when initializing the server.
      --        For example, to see the options for `lua_ls`, you could go to: https://luals.github.io/wiki/settings/

      -- Ensure the servers and tools above are installed
      --  To check the current status of installed tools and/or manually install
      --  other tools, you can run
      --    :Mason
      --
      --  You can press `g?` for help in this menu.
      -- require('mason').setup()
      -- local lspconfig = require('lspconfig')
      local neoconf = require('neoconf')
      for server, config in pairs(opts.servers) do
        -- Add capabilities for blink.cmp
        config.capabilities = require('blink.cmp').get_lsp_capabilities(config.capabilities)

        -- Work around for neoconf
        local neoconf_settings = neoconf.get(server)
        if neoconf_settings then
          -- Deep merge settings.
          -- Note: simple merge might be enough for buildFlags
          config.settings = vim.tbl_deep_extend("force", config.settings or {}, neoconf_settings)
        end


        --- Otherwise set up the server the native way
        vim.lsp.config[server] = config
        vim.lsp.enable(server)
      end

      -- You can add other tools here that you want Mason to install
      -- for you, so that they are available from within Neovim.
      -- local ensure_installed = vim.tbl_keys(servers or {})
      -- vim.list_extend(ensure_installed, {
      --   'stylua', -- Used to format Lua code
      -- })
      -- require('mason-tool-installer').setup { ensure_installed = ensure_installed }

      -- require('mason-lspconfig').setup {
      --   handlers = {
      --     function(server_name)
      --       local server = opts[server_name] or {}
      --       -- This handles overriding only values explicitly passed
      --       -- by the server configuration above. Useful when disabling
      --       -- certain features of an LSP (for example, turning off formatting for ts_ls)
      --       server.capabilities = vim.tbl_deep_extend('force', {}, capabilities, server.capabilities or {})
      --       require('lspconfig')[server_name].setup(server)
      --     end,
      --   },
      -- }
    end,
  },

}

