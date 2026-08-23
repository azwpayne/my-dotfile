-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
local opt = vim.opt

-- UI config
-- opt.colorcolumn = "100" -- line length marker at 100 columns
opt.relativenumber = true -- add numbers to each line on the left side

-- Indentation
opt.autoindent = true -- copy indent from current line when starting a new line

-- Searching
opt.incsearch = true -- search as characters are entered
opt.hlsearch = true -- do not highlight matches
opt.ignorecase = true -- ignore case in searches by default
opt.smartcase = true -- but make it case sensitive if an uppercase is entered

-- -- LSP Server to use for Python.
-- -- Set to "basedpyright" to use basedpyright instead of pyright.
-- vim.g.lazyvim_python_lsp = "pyright"
-- -- Set to "ruff_lsp" to use the old LSP implementation version.
-- vim.g.lazyvim_python_ruff = "ruff"
