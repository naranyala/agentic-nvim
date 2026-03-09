-- =============================================================================
-- Neovim Options Configuration
-- =============================================================================
-- Core Neovim settings for a modern editing experience
-- =============================================================================

local opt = vim.opt

-- =============================================================================
-- General Settings
-- =============================================================================

opt.number = true                    -- Show line numbers
opt.relativenumber = true            -- Relative line numbers
opt.cursorline = true                -- Highlight current line
opt.signcolumn = "yes"               -- Always show sign column
opt.colorcolumn = "80,100,120"       -- Show color columns

-- =============================================================================
-- Tabs & Indentation
-- =============================================================================

opt.tabstop = 2                      -- Number of spaces for a tab
opt.shiftwidth = 2                   -- Number of spaces for autoindent
opt.expandtab = true                 -- Use spaces instead of tabs
opt.smartindent = true               -- Smart autoindenting
opt.breakindent = true               -- Break indent for wrapped lines

-- =============================================================================
-- Search & Highlight
-- =============================================================================

opt.ignorecase = true                -- Ignore case in search
opt.smartcase = true                 -- Don't ignore case with uppercase
opt.hlsearch = true                  -- Highlight search results
opt.incsearch = true                 -- Incremental search
opt.wrapscan = true                  -- Wrap around when searching

-- =============================================================================
-- Window & Split Behavior
-- =============================================================================

opt.splitright = true                -- Vertical splits to the right
opt.splitbelow = true                -- Horizontal splits below
opt.scrolloff = 8                    -- Lines of context
opt.sidescrolloff = 8                -- Columns of context
opt.winminwidth = 5                  -- Minimum window width

-- =============================================================================
-- Performance & Display
-- =============================================================================

opt.termguicolors = true             -- True color support
opt.background = "dark"              -- Dark background by default
opt.showmode = false                 -- Don't show mode in cmdline
opt.updatetime = 200                 -- Faster completion
opt.timeoutlen =300                  -- Faster key sequence completion
opt.lazyredraw = true                -- Don't redraw while executing macros

-- =============================================================================
-- Clipboard & Undo
-- =============================================================================

opt.clipboard = "unnamedplus"        -- Use system clipboard
opt.undofile = true                  -- Persistent undo
opt.undolevels = 10000               -- Maximum undo levels

-- =============================================================================
-- Mouse & Cursor
-- =============================================================================

opt.mouse = "a"                      -- Enable mouse in all modes
opt.mousemodel = "extend"            -- Mouse behavior
opt.guicursor = "n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50"
                                     -- Cursor shape for different modes
opt.guicursor:append({ "a:blinkon700-blinkoff300" })
                                     -- Cursor blinking

-- =============================================================================
-- Completion & Menu
-- =============================================================================

opt.completeopt = "menuone,noselect" -- Better completion menu
opt.pumheight = 10                   -- Popup menu height
opt.pumblend = 10                    -- Popup menu transparency
opt.wildmode = "longest:full,full"   -- Command-line completion
opt.wildignore = ".git,.hg,.svn,*.pyc,*.o,*.out,*.jpg,*.jpeg,*.png,*.gif,*.zip,**/tmp/**,*.DS_Store,**/node_modules/**,**/venv/**"

-- =============================================================================
-- File & Encoding
-- =============================================================================

opt.encoding = "UTF-8"               -- Internal encoding
opt.fileencoding = "UTF-8"           -- File encoding
opt.backup = false                   -- Don't create backup files
opt.writebackup = false              -- Don't create write backup
opt.swapfile = false                 -- Don't create swap files
opt.backupcopy = "auto"              -- Backup copy method

-- =============================================================================
-- Netrw (Disable - Using oil.nvim instead)
-- =============================================================================

-- Disable netrw file explorer (oil.nvim handles this)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Clear netrw mappings
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    -- Unmap netrw mappings if they exist
    pcall(vim.keymap.del, "n", "<leader>e")
  end,
})

-- =============================================================================
-- Conceal & Fold
-- =============================================================================

opt.conceallevel = 2                 -- Hide concealed text
opt.foldenable = true                -- Enable folds
opt.foldlevel = 99                   -- Open all folds by default
opt.foldmethod = "expr"              -- Expression folding
opt.foldexpr = "nvim_treesitter#foldexpr()"
                                     -- Treesitter folding (if available)

-- =============================================================================
-- Spell Check (Optional)
-- =============================================================================

-- opt.spell = true                   -- Enable spell checking
-- opt.spelllang = { "en" }           -- Spell check language

-- =============================================================================
-- Line Wrap
-- =============================================================================

opt.wrap = false                     -- Don't wrap lines by default
