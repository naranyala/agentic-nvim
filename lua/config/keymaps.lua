-- =============================================================================
-- Neovim Keymaps Configuration
-- =============================================================================
-- Essential keybindings for efficient editing
-- =============================================================================

local map = vim.keymap.set

-- =============================================================================
-- General Leader Key
-- =============================================================================

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- =============================================================================
-- Basic Operations
-- =============================================================================

-- Better window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Resize windows with arrow keys
map("n", "<C-Up>", ":resize -2<CR>", { desc = "Decrease window height" })
map("n", "<C-Down>", ":resize +2<CR>", { desc = "Increase window height" })
map("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
map("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

-- Better indenting
map("v", "<", "<gv", { desc = "Indent left and reselect" })
map("v", ">", ">gv", { desc = "Indent right and reselect" })

-- Move text up and down in visual mode
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Keep cursor in place when scrolling
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down and center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up and center" })

-- Keep cursor in place when searching
map("n", "n", "nzzzv", { desc = "Next search result and center" })
map("n", "N", "Nzzzv", { desc = "Previous search result and center" })

-- Paste without yanking
map("x", "<leader>p", [["_dP]], { desc = "Paste without yanking" })

-- Copy to system clipboard
map({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank to clipboard" })
map("n", "<leader>Y", [["+Y]], { desc = "Yank line to clipboard" })

-- Delete to black hole
map({ "n", "v" }, "<leader>d", [["_d]], { desc = "Delete to black hole" })

-- Quick fix navigation
map("n", "<leader>cn", "<cmd>cnext<CR>", { desc = "Next quickfix" })
map("n", "<leader>cp", "<cmd>cprev<CR>", { desc = "Previous quickfix" })
map("n", "<leader>cc", "<cmd>cclose<CR>", { desc = "Close quickfix" })
map("n", "<leader>cl", "<cmd>clist<CR>", { desc = "List quickfix" })

-- =============================================================================
-- Buffer Management
-- =============================================================================

map("n", "<leader>bn", "<cmd>enew<CR>", { desc = "New buffer" })
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Delete buffer" })
map("n", "<leader>bf", "<cmd>bfirst<CR>", { desc = "First buffer" })
map("n", "<leader>bl", "<cmd>blast<CR>", { desc = "Last buffer" })
map("n", "<leader>bp", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>bn", "<cmd>bnext<CR>", { desc = "Next buffer" })

-- Close all buffers except current
map("n", "<leader>bo", "<cmd>%bdelete|edit#|bdelete#<CR>", { desc = "Delete other buffers" })

-- =============================================================================
-- File Operations
-- =============================================================================

map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save file" })
map("n", "<leader>W", "<cmd>wa<CR>", { desc = "Save all files" })
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit" })
map("n", "<leader>Q", "<cmd>qa<CR>", { desc = "Quit all" })

-- =============================================================================
-- Search & Replace
-- =============================================================================

-- Clear search highlight
map("n", "<leader>sh", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- Replace under cursor in current file
map("n", "<leader>sr", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word under cursor" })

-- =============================================================================
-- Diagnostics
-- =============================================================================

map("n", "<leader>cd", vim.diagnostic.setloclist, { desc = "Open diagnostics list" })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })

-- =============================================================================
-- Terminal
-- =============================================================================

-- Toggle terminal
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- =============================================================================
-- Utilities
-- =============================================================================

-- Toggle options
map("n", "<leader>ul", "<cmd>setlocal cursorline!<CR>", { desc = "Toggle cursorline" })
map("n", "<leader>un", "<cmd>setlocal number!<CR>", { desc = "Toggle line numbers" })
map("n", "<leader>ur", "<cmd>setlocal relativenumber!<CR>", { desc = "Toggle relative numbers" })
map("n", "<leader>uw", "<cmd>setlocal wrap!<CR>", { desc = "Toggle word wrap" })
map("n", "<leader>us", "<cmd>setlocal spell!<CR>", { desc = "Toggle spell check" })

-- Show which key was pressed (debug)
-- map("n", "<leader>k", "<cmd>set showcmd!<CR>", { desc = "Toggle showcmd" })
