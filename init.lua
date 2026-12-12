vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
require("config.keybinds")
require("config.filetypes")
require("config.lsp")
require("config.lazy")

vim.opt.clipboard = "unnamedplus"
