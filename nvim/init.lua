-- Line numbers
vim.opt.number = true         -- absolute line number on the cursor line
vim.opt.relativenumber = true -- relative numbers on every other line
vim.opt.cursorline = true     -- highlight the current line

-- Indentation
vim.opt.autoindent = true     -- copy indent from current line on new lines
vim.opt.smartindent = true    -- add extra indent after lines like `{`
vim.opt.expandtab = true      -- insert spaces instead of tabs
vim.opt.tabstop = 4           -- a tab displays as 4 columns
vim.opt.softtabstop = 4       -- 4 spaces per Tab while editing
vim.opt.shiftwidth = 4        -- 4 spaces per autoindent/`>>`/`<<` step
vim.opt.breakindent = true    -- wrapped lines keep their indentation

-- Per-language indentation rules (e.g. Lua, Python, JS)
vim.cmd("filetype plugin indent on")
