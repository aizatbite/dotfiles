-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local diagnostics_active = true

vim.keymap.set("n", "<leader>td", function()
  diagnostics_active = not diagnostics_active
  if diagnostics_active then
    vim.diagnostic.show()
    vim.notify("LSP diagnostics enabled", vim.log.levels.INFO)
  else
    vim.diagnostic.hide()
    vim.notify("LSP diagnostics disabled", vim.log.levels.INFO)
  end
end, { desc = "Toggle LSP diagnostics" })
