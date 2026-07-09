return {
  {
  "zbirenbaum/copilot.lua",
  cmd = "Copilot",
  event = "InsertEnter",
  keys = {
    {
      "<C-Tab>",
      function()
          vim.api.nvim_echo({ { "--- Triggering Copilot ---", "WarningMsg" } }, false, {})
          require("copilot.suggestion").next()
      end,
      mode = "i",
      desc = "Trigger Copilot Suggestion",
    },
  },
  config = function()
    require("copilot").setup({
      suggestion = {
        enabled = true,
        -- Auto-suggest as you type
        auto_trigger = false,
        keymap = {
          -- Key to accept the suggestion
          accept = "<C-l>",
          -- You can also map keys to cycle through suggestions
          next = "<C-Right>",
          prev = "<C-Left>",
          dismiss = "<C-x>",
        },
      },
      -- Disable the panel (optional, usually not needed if you use ghost text)
      panel = { enabled = false },
    })
    -- Suggestions color
    vim.api.nvim_set_hl(0, "CopilotSuggestion", { fg = "#fab387", italic = true, force = true })
  end,
  }
}
