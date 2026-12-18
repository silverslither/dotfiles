local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out,                            "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.o.termguicolors = true

vim.g.basic_terminal = vim.g.vscode or (os.getenv("TERM") == "linux" and not vim.g.started_by_firenvim)

if not vim.g.basic_terminal then
    vim.o.background = "dark"
    vim.cmd.colorscheme("slither")
end

require("lazy").setup({
    spec = "plugins",
    rocks = {
        enabled = false
    }
})
require("slither")
