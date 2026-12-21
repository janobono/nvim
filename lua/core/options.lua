local opt = vim.opt

-- Appearance
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.termguicolors = true
opt.wrap = false
opt.linebreak = true
opt.breakindent = true
opt.scrolloff = 4
opt.sidescrolloff = 8

-- Interaction
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.splitbelow = true
opt.splitright = true
opt.timeoutlen = 300
opt.updatetime = 250

-- Indentation
opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true

-- Completion
opt.completeopt = { "menu", "menuone", "noselect" }
opt.pumheight = 10

-- File handling
opt.undofile = true
opt.autoread = true
