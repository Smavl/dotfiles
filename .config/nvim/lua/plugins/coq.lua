return {
  "whonore/Coqtail",
  ft = "coq",
  config = function()
    -- Coqtail configuration
    vim.g.coqtail_nomap = 0
    
    -- Optional: Custom keymaps (if you disabled default ones)
    -- vim.keymap.set('n', '<leader>cc', '<Plug>CoqStart', { desc = 'Start Coq' })
    -- vim.keymap.set('n', '<leader>cq', '<Plug>CoqStop', { desc = 'Stop Coq' })
    -- vim.keymap.set('n', '<leader>cq', '<Plug>CoqStop', { desc = 'Stop Coq' })
  end,
}
