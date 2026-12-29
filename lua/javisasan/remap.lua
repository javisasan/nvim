vim.g.mapleader = " "

local map = vim.keymap.set

map("n", "<leader>t", vim.cmd.Ex)
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Guardar archivo" })
map("n", "<leader>q", ":q<CR>")
map("n", "<leader>Q", ":bd<CR>")
map("n", "<leader>j", "10j")
map("n", "<leader>k", "10k")
map("n", "<leader>;", "$a;<Esc>")

map("i", "jj", "<Esc>")

-- Limpiar búsqueda
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Limpiar búsqueda" })

-- Moverse entre ventanas
map("n", "<C-h>", "<C-w>h", { desc = "Ventana izquierda" })
map("n", "<C-j>", "<C-w>j", { desc = "Ventana inferior" })
map("n", "<C-k>", "<C-w>k", { desc = "Ventana superior" })
map("n", "<C-l>", "<C-w>l", { desc = "Ventana derecha" })

-- Mover líneas en modo visual
map("v", "J", ":m '>+1<cr>gv=gv")
map("v", "K", ":m '<-2<cr>gv=gv")

-- Mantener selección al indentar
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Pegar sin perder el contenido del registro
map("x", "<leader>p", [["_dP]], { desc = "Pegar sin sobrescribir registro" })

-- Dividir ventanas
map("n", "<leader>sv", "<cmd>vsplit<cr>", { desc = "División vertical" })
map("n", "<leader>sh", "<cmd>split<cr>", { desc = "División horizontal" })
