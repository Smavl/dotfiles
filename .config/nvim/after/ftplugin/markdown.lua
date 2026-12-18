-- Readability: soft-wrap at word boundaries, hide markup chars (**, `, link URLs)
-- except on the cursor line in normal mode.
vim.opt_local.wrap = true
vim.opt_local.linebreak = true
vim.opt_local.breakindent = true
vim.opt_local.conceallevel = 2
vim.opt_local.concealcursor = ""
vim.opt_local.spell = true
vim.b.undo_ftplugin = (vim.b.undo_ftplugin or "")
  .. "\n setlocal wrap< linebreak< breakindent< conceallevel< concealcursor< spell<"

-- Auto-pair `$` for math (mini.pairs). Not after a backslash, so `\$` stays literal.
if not MiniPairs then return end

MiniPairs.map_buf(0, "i", "$", { action = "closeopen", pair = "$$", neigh_pattern = "^[^\\]" })

vim.b.undo_ftplugin = (vim.b.undo_ftplugin or "") .. "\n lua MiniPairs.unmap_buf(0, 'i', '$', '$$')"
