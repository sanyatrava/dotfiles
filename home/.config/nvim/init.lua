vim.g.mapleader = " "

local o = vim.opt
o.number         = true
o.mouse          = "a"
o.clipboard      = "unnamedplus"   -- общий буфер обмена (нужен wl-clipboard)
o.termguicolors  = true
o.expandtab      = true
o.shiftwidth     = 4
o.tabstop        = 4
o.smartindent    = true
o.ignorecase     = true
o.smartcase      = true
o.splitright     = true
o.splitbelow     = true
o.scrolloff      = 5
o.cursorline     = true
o.wrap           = true
o.linebreak      = true
o.undofile       = true
o.swapfile       = false
o.updatetime     = 250

-- Ctrl + Backspace в kitty приходит как <C-h>: стираем слово, а не символ
vim.keymap.set("i", "<C-h>", "<C-w>")

-- Esc сбрасывает подсветку поиска, Ctrl+S сохраняет
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")
vim.keymap.set({ "n", "i" }, "<C-s>", "<cmd>write<CR>")

vim.cmd.colorscheme("paper")
