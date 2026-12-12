-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("n", "<leader>cR", function()
  vim.cmd("lsp restart")
  vim.cmd("checktime") -- Reloads files changed on disk
  vim.notify("LSP restarted & buffers refreshed", vim.log.levels.INFO)
end, { desc = "Restart LSP & Refresh Buffers" })
