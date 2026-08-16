vim.g.mapleader = " "
vim.keymap.set("n" , "<leader>op" , vim.cmd.Ex)

vim.keymap.set("n", "<leader>]", ":bn<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>[", ":bp<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>bd", ":w | bd!<CR>", { noremap = true, silent = true })

-- Window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { noremap = true, silent = true })
vim.keymap.set("n", "<C-j>", "<C-w>j", { noremap = true, silent = true })
vim.keymap.set("n", "<C-k>", "<C-w>k", { noremap = true, silent = true })
vim.keymap.set("n", "<C-l>", "<C-w>l", { noremap = true, silent = true })
