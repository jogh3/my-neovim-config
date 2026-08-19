require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map({"n","v"},"<del>","\"_x")
map({"n","v"},"d","\"_x")
map("i", "<k7>","<c-o>^")

vim.keymap.set("x", "<s-right>", "e")
vim.keymap.set("x", "<s-left>", "b") -- could be "ge" instead

vim.keymap.set("n", "<s-right>", "e")
vim.keymap.set("n", "<s-left>", "b") -- could be "ge" instead
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
