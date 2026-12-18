# Neovim Config 

## Work flows 

## To adjust

- [x] github repo (add to dotfiles, either basic or use stow or chezmoi)
    - [x] Done with stow
- [x] Adjust color for ghost_text (blink or colorscheme)
    - [x] Done with `vim.cmd("hi link BlinkCmpGhostText Comment")`
- [ ] Can manual definitions of LPS's be avoided (mason, mason-lspconfig ...)
- [x] Lua - ignore globals (or something)
    - [x] Done with lazydev.nvim
- [x] fix vimTex
- [ ] testing in rust (quicklist? loclist? ) (Compile-edit-compile cycle?)
- [x] Copilot integration (with toggle keybind)
    - [x] Manual trigger with `<C-Tab>` (auto-trigger toggle is commented out in `config/keymaps.lua`)
- [x] Code actions?
    - [x] `gra` (built-in) or `<leader>ca` (fzf-lua picker), both only when an LSP is attached


## Plugins - Essentials

- [TODO comments](https://github.com/folke/todo-comments.nvim) 

## Plugins - consideration 

- [LuaLine - status line ](https://github.com/nvim-lualine/lualine.nvim) 
- [mini status line](https://github.com/echasnovski/mini.nvim/blob/main/readmes/mini-statusline.md) 
- [snacks](https://github.com/folke/snacks.nvim) 
    - Ident 
- [mini-move](https://github.com/echasnovski/mini.move) 


## Plugins to keep in mind

- [Mini](https://github.com/echasnovski/mini.nvim/)
- [conform - formatting ](https://github.com/stevearc/conform.nvim) 

