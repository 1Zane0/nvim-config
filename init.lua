vim.g.mapleader = " "
vim.g.maplocalleader = " "


require('config.options')

require('config.keybinds')
require('config.lazy')

vim.opt.clipboard = "unnamedplus"
