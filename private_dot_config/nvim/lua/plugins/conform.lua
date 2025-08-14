-- lua/plugins/conform.lua
return {
  "stevearc/conform.nvim",
  -- Remove custom keys - LazyVim provides <leader>cf for formatting
  opts = {
    notify_on_error = false,
    -- Remove format_on_save - LazyVim handles this automatically
    formatters_by_ft = {
      python = { "ruff_format", "ruff_fix" },
      lua = { "stylua" },
      -- You can add other languages here
      javascript = { { "prettierd", "prettier" } },
      typescript = { { "prettierd", "prettier" } },
      json = { { "prettierd", "prettier" } },
      yaml = { { "prettierd", "prettier" } },
      markdown = { { "prettierd", "prettier" } },
    },
  },
}
