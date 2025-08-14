-- Set Python LSP preferences before plugins load
vim.g.lazyvim_python_lsp = "basedpyright"
vim.g.lazyvim_python_ruff = ""
-- Use system Python where packages are installed
--vim.g.python3_host_prog = "/usr/bin/python3"
-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
