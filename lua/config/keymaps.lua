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
map("n", "<C-/>", "gcc", { remap = true, desc = "Toggle Comment" })
map("x", "<C-/>", "gc", { remap = true, desc = "Toggle Comment" })
