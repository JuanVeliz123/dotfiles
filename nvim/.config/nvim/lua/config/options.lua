-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.clipboard = "unnamedplus" -- sync with system clipboard

-- Use the directory nvim was launched from as the project root (pickers, grep,
-- explorer, dashboard) instead of walking up to the git/LSP root.
vim.g.root_spec = { "cwd" }

-- Don't format on save (toggle back per session with <leader>uf)
vim.g.autoformat = false
