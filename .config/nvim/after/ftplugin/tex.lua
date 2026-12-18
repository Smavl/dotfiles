-- Auto-pair `$` for math (mini.pairs). Not after a backslash, so `\$` stays literal.
if not MiniPairs then return end

MiniPairs.map_buf(0, "i", "$", { action = "closeopen", pair = "$$", neigh_pattern = "^[^\\]" })

vim.b.undo_ftplugin = (vim.b.undo_ftplugin or "") .. "\n lua MiniPairs.unmap_buf(0, 'i', '$', '$$')"
