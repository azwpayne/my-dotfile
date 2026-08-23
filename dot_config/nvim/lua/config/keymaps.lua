-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--

-- mapping keymap
local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" }) -- remap ; to : for easier command mode access
map("i", "jk", "<ESC>")                                 -- exit insert mode by pressing jk

-- ignore arrow keys
-- local nomap = vim.api.nvim_set_keymap
-- nomap('n', '<Left>', [[:echoe "Use h"<CR>]], { noremap = true, silent = false })
-- nomap('n', '<Right>', [[:echoe "Use l"<CR>]], { noremap = true, silent = false })
-- nomap('n', '<Up>', [[:echoe "Use k"<CR>]], { noremap = true, silent = false })
-- nomap('n', '<Down>', [[:echoe "Use j"<CR>]], { noremap = true, silent = false })
