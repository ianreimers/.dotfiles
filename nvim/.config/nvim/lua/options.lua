-- Enable faster startup by caching compiled lua modules
vim.loader.enable()

-- Set <space> as the leader key
-- `:help mapleader`
-- Note: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Nerd font must also be selected in the terminal
vim.g.have_nerd_font = true

-- Netrw
vim.g.netrw_liststyle = 3
vim.g.netrw_keepdir = 0

-- [[ Setting options ]]
-- 	See: `:help vim.o`
-- NOTE: For more options, you can see `:help option-list`

vim.o.number = true
vim.o.relativenumber = true

-- Enables mouse mode. Useful for resizing splits
vim.o.mouse = "a"

-- Don't show the mode since it's already in the status line?
-- 	NOTE: I'm wondering if this is due to future plugin (i.e., mini statusline)
vim.o.showmode = false

-- Enable unfo/redo cahnges even after closing and reopening a file
vim.o.undofile = true

-- Case-insensitive searching UNLESS \C or one or more cap letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

-- Keep signcolumns on by default
vim.o.signcolumn = "yes"

-- Decrease update time?
vim.o.updatetime = 250

-- Decrease mapped sequence wait time?
-- 	E.x. pressing <leader> and waiting
vim.o.timeoutlen = 300

-- Configure how new splits should be opened
vim.o.splitright = true
vim.o.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
--
--  Notice listchars is set using `vim.opt` instead of `vim.o`.
--  It is very similar to `vim.o` but offers an interface for conveniently interacting with tables.
--   See `:help lua-options`
--   and `:help lua-guide-options`
vim.o.list = true
vim.opt.listchars = { tab = "» ", trail = ".", nbsp = "␣" }

-- Preview substitutions live, as you type!
vim.o.inccommand = "split"

-- Show which line your cursor is on
vim.o.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor
vim.o.scrolloff = 10

-- if performing and operation that would fail due to unsaved changed in the buffer (like `:q`),
-- instead raise a dialog asking  you wish to save the current file(s)
-- See `:help 'confirm'`
-- vim.o.confirm = false

vim.o.wrap = false


vim.opt.shiftwidth = 2
vim.opt.softtabstop = -1
vim.opt.expandtab = true


vim.o.background= 'dark'

vim.o.termguicolors = true
