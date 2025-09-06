return {
  { -- https://github.com/lervag/vimtex
  "lervag/vimtex",
  lazy = false,     -- we don't want to lazy load VimTeX
  -- tag = "v2.15", -- uncomment to pin to a specific release
  init = function()
    -- VimTeX configuration goes here, e.g.
    -- vim.g.vimtex_view_method = "zathura"
    vim.g.vimtex_view_method = "zathura_simple" -- For simple variant without xdotool
    -- If you want another compiler backend, you can change it as follows. The list of
    -- supported backends and further explanation is provided in the documentation,
    -- see ":help vimtex-compiler".
    vim.g.vimtex_compiler_method = 'latexmk'
    -- vim.g.vimtex_compiler_latexmk = {options = {'-shell-escape'}}
    vim.g.vimtex_compiler_latexmk = { options = {
      "-shell-escape",
      "-verbose",
      "-file-line-error",
      "-synctex=1",
      "-interaction=nonstopmode",
    },
}
    -- vim.g.vimtex_compiler_latexmk = {options = {'-pdf', '-bibtex'} }
    -- Most VimTeX mappings rely on localleader and this can be changed with the
    -- following line.
    vim.g.maplocalleader = ','
  end
  }
}
