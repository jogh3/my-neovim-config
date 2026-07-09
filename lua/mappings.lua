require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map({"n","v"},"<del>","\"_x")
map({"n","v"},"d","\"_x")
map("i", "<k7>","<c-o>^")
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
