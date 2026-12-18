return {
    "stevearc/oil.nvim",
    lazy = false,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
        win_options = {
            signcolumn = "yes"
        },
        delete_to_trash = true,
        constrain_cursor = "name",
        view_options = {
            show_hidden = true
        }
    },
    keys = {
        { "<leader>e", vim.cmd.Oil },
    },
}
