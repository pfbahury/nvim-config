-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- LSP HELP
map("i", "<C-k>", vim.lsp.buf.signature_help, { desc = "LSP Signature Help" })

-- Floating terminal keymap
map({ "n", "t" }, "<C-;>", function()
  Snacks.terminal.focus(nil, { cwd = LazyVim.root() })
end, { desc = "Terminal (Root Dir)" })

-- Ctrl-/ to toggle comment
vim.keymap.del("n", "<C-_>")
vim.keymap.del("t", "<C-_>")
map("n", "<C-_>", "gcc", { remap = true, desc = "Toggle Comment" })
map("x", "<C-_>", "gc", { remap = true, desc = "Toggle Comment" })

local gitignore = require("gitignore")
map("n", "<leader>gi", gitignore.generate, { desc = "Create .gitignore" })

-- Ctrl-Backspace to delete previous word while in insert mode
map("i", "<C-H>", "<C-w>", { desc = "Delete previous word" })
