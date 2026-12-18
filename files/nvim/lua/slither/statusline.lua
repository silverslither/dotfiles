local separators = {
    component = { left = "", right = "" },
    section = { left = "", right = "" },
}

local diagnostics = {
    text = { error = "E:", warn = "W:", info = "I:", hint = "H:" },
    icons = { error = "󰅚 ", warn = "󰀪 ", info = "󰋽 ", hint = "󰌶 " },
}

local fileformat = {
    text = { unix = "LF", dos = "CRLF", mac = "CR" },
    icons = { unix = " ", dos = " ", mac = " " },
}

local mode_map = {
    ["n"] = "NORMAL",
    ["no"] = "O-PENDING",
    ["nov"] = "O-PENDING",
    ["noV"] = "O-PENDING",
    ["no\22"] = "O-PENDING",
    ["niI"] = "NORMAL",
    ["niR"] = "NORMAL",
    ["niV"] = "NORMAL",
    ["nt"] = "NORMAL",
    ["ntT"] = "NORMAL",
    ["v"] = "VISUAL",
    ["vs"] = "VISUAL",
    ["V"] = "V-LINE",
    ["Vs"] = "V-LINE",
    ["\22"] = "V-BLOCK",
    ["\22s"] = "V-BLOCK",
    ["s"] = "SELECT",
    ["S"] = "S-LINE",
    ["\19"] = "S-BLOCK",
    ["i"] = "INSERT",
    ["ic"] = "INSERT",
    ["ix"] = "INSERT",
    ["R"] = "REPLACE",
    ["Rc"] = "REPLACE",
    ["Rx"] = "REPLACE",
    ["Rv"] = "V-REPLACE",
    ["Rvc"] = "V-REPLACE",
    ["Rvx"] = "V-REPLACE",
    ["c"] = "COMMAND",
    ["cv"] = "EX",
    ["ce"] = "EX",
    ["r"] = "REPLACE",
    ["rm"] = "MORE",
    ["r?"] = "CONFIRM",
    ["!"] = "SHELL",
    ["t"] = "TERMINAL",
}

local highlight_map = {
    ["VISUAL"] = "_visual",
    ["V-BLOCK"] = "_visual",
    ["V-LINE"] = "_visual",
    ["SELECT"] = "_visual",
    ["S-LINE"] = "_visual",
    ["S-BLOCK"] = "_visual",
    ["REPLACE"] = "_replace",
    ["V-REPLACE"] = "_replace",
    ["INSERT"] = "_insert",
    ["COMMAND"] = "_command",
    ["EX"] = "_command",
    ["MORE"] = "_command",
    ["CONFIRM"] = "_command",
    ["TERMINAL"] = "_terminal",
}

if vim.g.statusline_icons == nil then
    vim.g.statusline_icons = not vim.g.basic_terminal
end

local ft_hlgroups = {}
local theme = nil
local function setup_highlights()
    ft_hlgroups = {}
    if vim.g.basic_terminal then return end

    local highlight_modes = { "normal", "visual", "replace", "insert", "command", "terminal" }
    local cs = require("slither.colorscheme")
    local colors = cs.colors
    theme = cs.statusline

    for _, mode in pairs(highlight_modes) do
        if theme[mode] == nil then theme[mode] = theme.normal end

        for _, i in pairs({ "a", "b", "c" }) do
            local m = theme[mode]
            if m[i] == nil then m[i] = theme.normal[i] end
            if m[i].fg == nil then m[i].fg = theme.normal[i].fg end
            if m[i].bg == nil then m[i].bg = theme.normal[i].bg end

            local gui = m[i].gui or ""
            if string.find(gui, "nocombine") == nil then
                gui = gui ~= "" and gui .. ",nocombine" or "nocombine"
            end

            vim.cmd.highlight("_statusline_" .. i .. "_" .. mode .. " guifg=" .. m[i].fg .. " guibg=" .. m[i].bg .. " gui=" .. gui)
        end

        vim.cmd.highlight("_statusline_ab_" .. mode .. " guifg=" .. theme[mode].a.bg .. " guibg=" .. theme[mode].b.bg .. " gui=nocombine")
        vim.cmd.highlight("_statusline_bc_" .. mode .. " guifg=" .. theme[mode].b.bg .. " guibg=" .. theme[mode].c.bg .. " gui=nocombine")
        vim.cmd.highlight("_statusline_ac_" .. mode .. " guifg=" .. theme[mode].a.bg .. " guibg=" .. theme[mode].c.bg .. " gui=nocombine")
    end

    vim.cmd.highlight("_statusline_b_diff_added guifg=" .. colors.git.added .. " guibg=" .. theme.normal.b.bg .. " gui=nocombine")
    vim.cmd.highlight("_statusline_b_diff_modified guifg=" .. colors.git.modified .. " guibg=" .. theme.normal.b.bg .. " gui=nocombine")
    vim.cmd.highlight("_statusline_b_diff_removed guifg=" .. colors.git.removed .. " guibg=" .. theme.normal.b.bg .. " gui=nocombine")

    vim.cmd.highlight("_statusline_b_diagnostic_error guifg=" .. colors.lsp.error .. " guibg=" .. theme.normal.b.bg .. " gui=nocombine")
    vim.cmd.highlight("_statusline_b_diagnostic_warn guifg=" .. colors.lsp.warning .. " guibg=" .. theme.normal.b.bg .. " gui=nocombine")
    vim.cmd.highlight("_statusline_b_diagnostic_info guifg=" .. colors.lsp.info .. " guibg=" .. theme.normal.b.bg .. " gui=nocombine")
    vim.cmd.highlight("_statusline_b_diagnostic_hint guifg=" .. colors.lsp.hint .. " guibg=" .. theme.normal.b.bg .. " gui=nocombine")
end

setup_highlights()
vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("slither.statusline", { clear = true }),
    callback = setup_highlights,
})

local devicons_ok, devicons = pcall(require, "nvim-web-devicons")
local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")

local highlight = "_normal"
local function hlg(section, group)
    group = group or highlight
    return "%#_statusline_" .. section .. group .. "#"
end

function _statusline()
    local bufnr = vim.api.nvim_get_current_buf()
    local mode = vim.api.nvim_get_mode().mode
    local mode_name = mode_map[mode] or ("UNKNOWN (" .. mode .. ")")
    local a = " " .. mode_name .. " "

    local mc = #vim.api.nvim_buf_get_extmarks(bufnr, mc_ns, 0, -1)
    if mc > 0 then
        a = a .. "(" .. (vim.o.follow and "=" or "") .. mc .. "×) "
    end

    local reg = vim.fn.reg_recording()
    if #reg > 0 then
        a = a .. "(@" .. reg .. ") "
    end

    highlight = highlight_map[mode_name] or "_normal"

    local _b = {}
    if vim.b.gitsigns_status and #vim.b.gitsigns_status > 0 then
        table.insert(_b, vim.b.gitsigns_status)
    end

    local d = {}
    local prefix = vim.g.statusline_icons and "icons" or "text"
    local counts = vim.diagnostic.count(bufnr)
    local n = counts[vim.diagnostic.severity.ERROR] or 0
    if n > 0 then table.insert(d, hlg("b", "_diagnostic_error") .. diagnostics[prefix].error .. n) end
    n = counts[vim.diagnostic.severity.WARN] or 0
    if n > 0 then table.insert(d, hlg("b", "_diagnostic_warn") .. diagnostics[prefix].warn .. n) end
    n = counts[vim.diagnostic.severity.INFO] or 0
    if n > 0 then table.insert(d, hlg("b", "_diagnostic_info") .. diagnostics[prefix].info .. n) end
    n = counts[vim.diagnostic.severity.HINT] or 0
    if n > 0 then table.insert(d, hlg("b", "_diagnostic_hint") .. diagnostics[prefix].hint .. n) end

    if #d > 0 then
        table.insert(_b, table.concat(d, " "))
    end
    local b = table.concat(_b, hlg("b") .. " " .. separators.component.left .. " ")

    local _x = {}
    n = vim.o.fileencoding
    if #n > 0 then table.insert(_x, n) end
    n = vim.o.fileformat
    if #n > 0 then
        local m = fileformat.text[n]
        if vim.g.statusline_icons then
            local icon = fileformat.icons[n]
            if icon ~= nil then
                m = icon .. m
            end
        end
        table.insert(_x, m)
    end
    n = vim.o.filetype
    if #n > 0 then
        if vim.g.statusline_icons and devicons_ok then
            local icon, group = devicons.get_icon_by_filetype(n)
            local hl_key = nil
            if group ~= nil and theme ~= nil then
                hl_key = "_" .. group
                if ft_hlgroups[hl_key] == nil then
                    local hlgroup = vim.api.nvim_get_hl(0, { name = group, link = false })
                    if hlgroup.fg ~= nil then
                        vim.cmd.highlight("_statusline_c" .. hl_key .. " guifg=#" .. string.format("%06x", hlgroup.fg) .. " guibg=" .. theme.normal.c.bg .. " gui=nocombine")
                        ft_hlgroups[hl_key] = true
                    else
                        hl_key = nil
                    end
                end
            end
            if icon == nil then
                icon = ""
                hl_key = nil
            end
            n = hlg("c", hl_key) .. icon .. hlg("c") .. " " .. n
        end
        table.insert(_x, n)
    end
    local x = table.concat(_x, " " .. separators.component.right .. " ") .. " "

    local separator = vim.g.basic_terminal and separators.component.left or separators.section.left
    local s = hlg("a") .. a
    if #b > 0 then
        b = " " .. b .. " "
        s = s .. hlg("ab") .. separator .. hlg("b") .. b
        s = s .. hlg("bc") .. separator .. hlg("c")
    else
        s = s .. hlg("ac") .. separator .. hlg("c")
    end
    s = s .. " %<%f %h%w%m%r "
    s = s .. "%="
    separator = vim.g.basic_terminal and separators.component.right or separators.section.right
    s = s .. x .. hlg("bc") .. separator .. hlg("b")
    s = s .. " %P " .. hlg("ab") .. separator .. hlg("a")
    s = s .. " %l:%c "
    return s
end

vim.g.active_statusline = "%{%v:lua._statusline()%}"
vim.g.inactive_statusline = " %<%f %h%w%m%r %=%l:%c "

vim.uv.new_timer():start(1000, 1000, function()
    vim.schedule(vim.cmd.redrawstatus)
end)
