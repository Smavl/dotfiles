return {
  {
    "ibhagwan/fzf-lua",
    -- optional for icon support
    dependencies = { "echasnovski/mini.icons" },

    -- Options
    -- preview = {
    --   default = 'bat'
    -- },
    config = function()
      -- calling `setup` is optional for customization
      require("fzf-lua").setup({})

      -- Set fzf-lua to be the default picker
      require("fzf-lua").register_ui_select()

      -- KEYMAPS 
      -- Buffers and files
      vim.keymap.set("n", "<c-p>", require('fzf-lua').files, { desc = "Find files in path" })
      vim.keymap.set("n", "<leader>fr", require('fzf-lua').zoxide, { desc = "[F]ind [O]ldfiles"})
      -- vim.keymap.set("n", "<leader><c-p>", require('fzf-lua').files, { desc = "Find files in path" })
      vim.keymap.set("n", "<leader>fo", require('fzf-lua').oldfiles, { desc = "[F]ind [O]ldfiles"})
      vim.keymap.set("n", "<leader>flb", require('fzf-lua').lines, { desc = "[F]ilter [L]ines ([B]uffer)"})
      vim.keymap.set("n", "<leader>fll", require('fzf-lua').lines, { desc = "[F]ilter [L]ines (current buffer)"})
      -- | `lgrep_curbuf`     | live grep current buffer                   |
      vim.keymap.set("n", "<leader>gb", require('fzf-lua').buffers, { desc = "[G]oto [B]uffers"})
      vim.keymap.set("n", "<leader>fb", require('fzf-lua').buffers, { desc = "[F]ilter [B]uffers"})
      -- resume
      vim.keymap.set("n", "<leader>g.", require('fzf-lua').resume, { desc = "resume"})
      vim.keymap.set("n", "<leader>f.", require('fzf-lua').resume, { desc = "resume"})
      -- builtins
      vim.keymap.set("n", "<leader>sbc", require('fzf-lua').builtin , { desc = "[S]how [B]uiltin [C]ommands"})
      vim.keymap.set("n", "<leader>sc", require('fzf-lua').commands , { desc = "[S]how [C]ommands"})
      vim.keymap.set("n", "<leader>sch", require('fzf-lua').command_history , { desc = "[S]how [H]istory ([C]ommand)"})
      vim.keymap.set("n", "<leader>sk", require('fzf-lua').keymaps, { desc = "[S]how [K]eymaps"})
      vim.keymap.set("n", "<leader>sht", require('fzf-lua').helptags, { desc = "[S]how [H]elp[t]ags"})
      vim.keymap.set("n", "<leader>sm", require('fzf-lua').manpages, { desc = "[S]how [M]anpages"})

      -- grep (search)
      vim.keymap.set("n", "<leader>ff", require('fzf-lua').live_grep_native, { desc = "[F]ilter / [G]rep Current Project (live)"})
      vim.keymap.set("n", "<leader>fw", require('fzf-lua').grep_cword, { desc = "[F]ilter [G]rep [W]ord"})
      vim.keymap.set("n", "<leader>fW", require('fzf-lua').grep_cWORD, { desc = "[F]ilter [G]rep [W]ORD"})
      vim.keymap.set("n", "<leader>fg", require('fzf-lua').grep, { desc = "[F]ilter [G]rep"})

      -- todo comments 
      vim.keymap.set("n", "<leader>ftodo", "<cmd>TodoFzfLua<CR>", { desc = "[F]ilter [todo]s"})
    end
  }
}

