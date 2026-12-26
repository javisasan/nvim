
-- ==========================================
-- GENERAL OPTIONS
-- ==========================================

local opt = vim.opt

-- Números de línea
opt.number = true
opt.relativenumber = true

-- Indentación
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true

-- Búsqueda
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Interfaz
--opt.termguicolors = true
--opt.signcolumn = "yes"
--opt.cursorline = true
--opt.wrap = false
--opt.scrolloff = 8
--opt.sidescrolloff = 8
--opt.colorcolumn = "100"

-- Ventanas
opt.splitright = true
opt.splitbelow = true

-- Portapapeles
opt.clipboard = "unnamedplus"

-- Comportamiento
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.splitright = true
opt.splitbelow = true
opt.confirm = true

-- Archivos
opt.undofile = true
opt.swapfile = false
opt.backup = false
opt.fileencoding = "utf-8"

-- Tiempo de respuesta
opt.updatetime = 250
opt.timeoutlen = 400

-- Completado
opt.completeopt = { "menu", "menuone", "noselect" }

-- Diagnósticos visuales
--opt.signcolumn = "yes"
