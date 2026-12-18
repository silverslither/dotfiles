return {
    "chomosuke/typst-preview.nvim",
    lazy = false,
    keys = {
        { "<leader>ll", "<Cmd>TypstPreview<CR>", ft = "typst" },
    },
    config = function()
        require("typst-preview").setup({
            open_cmd = "setsid -f chromium --incognito --hide-scrollbars --log-level=3 --app='%s' </dev/null >/dev/null 2>&1",
            dependencies_bin = {
                tinymist = vim.fn.stdpath("data") .. "/mason/bin/tinymist",
                websocat = "websocat"
            }
        })
    end
}
