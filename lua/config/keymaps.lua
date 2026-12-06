
vim.g.mapleader = " "

local map = vim.keymap.set

-- Basic keybindings
map("n", ";", ":")
map("n", "<leader>w", "<cmd>write<CR>")
map("n", "<leader>q", "<cmd>quit<CR>")

-- File explorer toggle
map("n", "<leader>e", "<cmd>Lexplore<CR>")

-- Buffer navigation
map("n", "<Tab>", "<cmd>bnext<CR>")
map("n", "<S-Tab>", "<cmd>bprevious<CR>")

-- Close current buffer
map("n", "<leader>bd", "<cmd>bdelete<CR>")

-- Window navigation
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

-- Clear search highlighting
map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Terminal navigation
map("t", "<Esc><Esc>", "<C-\\><C-n>")
map("t", "<C-h>", "<C-\\><C-n><C-w>h")
map("t", "<C-l>", "<C-\\><C-n><C-w>l")
map("n", "<leader>t", "<cmd>botright 12split | terminal<CR>")
