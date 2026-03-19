local g = vim.g       -- Global variables
local set = vim.opt   -- Set options (global/buffer/windows-scoped)

--syntax enable " enable syntax highglighting
vim.cmd[[
filetype plugin indent on
set noshowmode
]]

-- Global Settings --
set.number = true -- enable numbers on vim
set.ruler = true -- to show lines and collumns below
set.cursorline = true -- highlight current line
set.confirm = true -- asking if u wish to save the current file
set.title = true -- show the tittle
set.showcmd = true -- show cmd below
set.cmdheight = 2 -- height cmd below

-- Mouse --
set.mouse = 'a' -- enable mouse visual mode

-- Syntax --
set.autoindent = true -- does nothing more than, copy the indentation from the previous line, when starting a new line

-- Text
set.clipboard = 'unnamedplus' -- to copy for outside the vim

-- Tab
set.tabstop= 4 -- set tab size
set.softtabstop= 4 -- set tab size
set.shiftwidth= 2 -- affect amount of indentation
set.expandtab = true

-- Backup
set.backup = false
set.writebackup = false
set.swapfile = false
set.breakindent = true
set.smartindent = true
set.smartcase = true
set.incsearch = true
set.hidden = true
set.conceallevel = 3
