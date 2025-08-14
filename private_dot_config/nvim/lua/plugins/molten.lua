return {
  "benlubas/molten-nvim",
  version = "^1.0.0", -- use version <2.0.0 to avoid breaking changes
  dependencies = { "3rd/image.nvim" },
  build = ":UpdateRemotePlugins",
  init = function()
    vim.g.molten_image_provider = "image.nvim"
    vim.g.molten_output_win_max_height = 20
  end,
  config = function()
    -- Molten keymaps
    vim.keymap.set("n", "<leader>mi", ":MoltenInit<CR>", { desc = "Initialize Molten" })
    vim.keymap.set("n", "<leader>me", ":MoltenEvaluateLine<CR>", { desc = "Evaluate line" })
    vim.keymap.set("v", "<leader>me", ":<C-u>MoltenEvaluateVisual<CR>gv", { desc = "Evaluate visual selection" })
    vim.keymap.set("n", "<leader>mr", ":MoltenReevaluateCell<CR>", { desc = "Re-evaluate cell" })
    vim.keymap.set("n", "<leader>md", ":MoltenDelete<CR>", { desc = "Delete cell" })
    vim.keymap.set("n", "<leader>mo", ":MoltenShowOutput<CR>", { desc = "Show/hide output" })
    vim.keymap.set("n", "<leader>mh", ":MoltenHideOutput<CR>", { desc = "Hide output" })
    vim.keymap.set("n", "<leader>ms", ":MoltenEnterOutput<CR>", { desc = "Enter output window" })
  end,
}
