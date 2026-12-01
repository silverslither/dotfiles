vim.o.number = true
vim.o.relativenumber = true

vim.o.signcolumn = "yes"

vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

vim.o.wrap = true
vim.o.linebreak = true

vim.o.smartindent = true

vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldmethod = "expr"

vim.o.backupdir = vim.fn.stdpath("state") .. "/backup//"
vim.o.backup = true

vim.o.undodir = vim.fn.stdpath("state") .. "/undo//"
vim.o.undofile = true

vim.o.incsearch = true

vim.o.scrolloff = 12

vim.o.cursorline = true
vim.o.cursorlineopt = "number"

vim.o.updatetime = 50

vim.opt.shortmess:append("c")
vim.o.showtabline = 1

vim.o.splitright = true

vim.o.synmaxcol = 1024

vim.o.modeline = false
