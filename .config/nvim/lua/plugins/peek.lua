return {
  -- https://github.com/toppair/peek.nvim
  -- Markdown preview in a separate window (webview). Requires deno.
  -- niri window rule for "Peek preview" lives in ~/.config/niri/config.kdl.
  "toppair/peek.nvim",
  ft = { "markdown" },
  build = "deno task --quiet build:fast",
  opts = {
    -- Chromium app mode: a bare window, no tabs or URL bar, titled "Peek preview" (matches the niri rule).
    -- peek passes the URL as a separate trailing arg, but chromium needs `--app=URL`,
    -- so wrap it: the URL lands in $0.
    app = { "sh", "-c", 'exec chromium --app="$0"' },
    theme = "dark",
    filetype = { "markdown" },
  },
  config = function(_, opts)
    local peek = require("peek")
    peek.setup(opts)
    vim.api.nvim_create_user_command("PeekOpen", peek.open, {})
    vim.api.nvim_create_user_command("PeekClose", peek.close, {})
  end,
  keys = {
    {
      "<leader>mp",
      function()
        local peek = require("peek")
        if peek.is_open() then peek.close() else peek.open() end
      end,
      ft = "markdown",
      desc = "[M]arkdown [P]review (peek)",
    },
  },
}
