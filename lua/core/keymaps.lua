-- Leader keys
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

map({ "n", "x" }, "<Space>", "<Nop>", { silent = true })

-- File operations
map("n", "<C-s>", "<cmd>write<CR>", { desc = "Save file" })
map("n", "<C-q>", "<cmd>quit<CR>", { desc = "Quit window" })
map("n", "<leader>sn", "<cmd>noautocmd write<CR>", { desc = "Save without autocommands" })

-- Editing
map("n", "x", '"_x', { desc = "Delete character without yanking" })
map("x", "<", "<gv", { desc = "Indent left" })
map("x", ">", ">gv", { desc = "Indent right" })
map("x", "p", "P", { desc = "Paste without replacing register" })

-- Scrolling
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down and center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up and center" })

-- Search
map("n", "n", "nzzzv", { desc = "Next search result" })
map("n", "N", "Nzzzv", { desc = "Previous search result" })
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlighting" })

-- Window resizing
map("n", "<Up>", "<cmd>resize -2<CR>", { desc = "Decrease window height" })
map("n", "<Down>", "<cmd>resize +2<CR>", { desc = "Increase window height" })
map("n", "<Left>", "<cmd>vertical resize -2<CR>", { desc = "Decrease window width" })
map("n", "<Right>", "<cmd>vertical resize +2<CR>", { desc = "Increase window width" })

-- Buffers
map("n", "<leader>x", "<cmd>bdelete<CR>", { desc = "Close buffer" })
map("n", "<leader>b", "<cmd>enew<CR>", { desc = "New buffer" })

-- Windows
map("n", "<leader>v", "<C-w>v", { desc = "Split vertically" })
map("n", "<leader>h", "<C-w>s", { desc = "Split horizontally" })
map("n", "<leader>se", "<C-w>=", { desc = "Equalize windows" })
map("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close window" })

-- Window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window below" })
map("n", "<C-k>", "<C-w>k", { desc = "Window above" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- Tabs
map("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "New tab" })
map("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close tab" })
map("n", "<leader>tn", "<cmd>tabnext<CR>", { desc = "Next tab" })
map("n", "<leader>tp", "<cmd>tabprevious<CR>", { desc = "Previous tab" })

-- Display
map("n", "<leader>lw", "<cmd>setlocal wrap!<CR>", { desc = "Toggle line wrapping" })

-- Diagnostics
local function show_diagnostic(diagnostic, bufnr)
    if diagnostic then
        vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
    end
end

map("n", "[d", function()
    vim.diagnostic.jump({ count = -1, on_jump = show_diagnostic })
end, { desc = "Previous diagnostic" })

map("n", "]d", function()
    vim.diagnostic.jump({ count = 1, on_jump = show_diagnostic })
end, { desc = "Next diagnostic" })

map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show diagnostic" })
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostics list" })
