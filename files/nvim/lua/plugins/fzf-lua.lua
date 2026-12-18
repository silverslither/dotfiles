local function _previewer(_, _, opts)
    local previewer = require("fzf-lua.previewer").new("builtin", opts)
    local parse_entry = previewer.parse_entry
    local max_size = 102400

    function previewer:parse_entry(entry_str, callback)
        local entry = parse_entry(self, entry_str, callback)
        if entry and entry.path and not entry.uri and not entry.cmd then
            local stat = vim.uv.fs_stat(entry.path)
            if stat and stat.type == "file" and stat.size > max_size then
                entry.bufnr = nil
                entry.cmd = { "head", "-c", tostring(max_size), "--", entry.path }
            end
        end
        return entry
    end

    return previewer
end

local function _config()
    local fzf_lua = require("fzf-lua")

    fzf_lua.setup({
        "skim",
        defaults = {
            fzf_opts = { ["--multi"] = false }
        },
        fzf_opts = {
            ["--algo"] = "arinae",
            ["--typos"] = true,
            ["--layout"] = "default",
            ["--no-multi"] = true
        },
        keymap = {
            fzf = {
                true,
                ["alt-a"] = false,
                ["tab"] = "up",
                ["shift-btab"] = "down"
            }
        },
        files = {
            no_ignore = true,
            hidden = false
        },
        winopts = {
            preview = {
                default = { new = _previewer }
            }
        }
    })
end

return {
    "ibhagwan/fzf-lua",
    lazy = false,
    keys = {
        { "<leader>fe", function() require("fzf-lua").files() end },
        { "<leader>fs", function() require("fzf-lua").live_grep() end },
        { "<leader>b",  function() require("fzf-lua").buffers() end },
        { "g/",         function() require("fzf-lua").lsp_document_symbols() end },
        { "grr",        function() require("fzf-lua").lsp_references({ jump1 = false }) end },
    },
    config = _config
}
