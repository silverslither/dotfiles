local firenvim = vim.g.started_by_firenvim

local m = {
    red      = "#F07178",
    green    = "#C3E88D",
    yellow   = "#FFCB6B",
    blue     = "#82AAFF",
    paleblue = "#B0C9FF",
    cyan     = "#89DDFF",
    purple   = "#C792EA",
    orange   = "#F78C6C",
}

local e = {
    bg           = firenvim and "#0F111A" or "#182030",
    bg_alt       = "#090B10",
    fg           = "#A6ACCD",
    fg_dark      = "#717CB4",
    selection    = "#3d4553",
    active       = firenvim and "#1A1C25" or "NONE",
    border       = "#232637",
    line_numbers = "#585e79",
    highlight    = "#1F2233",
    disabled     = "#464B5D",
    accent       = "#84FFFF",
    link         = "#80CBC4",
    title        = "#EEFFFF",
}

local bg = firenvim and e.bg or "NONE"

local git = {
    added    = m.green,
    modified = m.blue,
    removed  = m.red,
}

local lsp = {
    error   = m.red,
    warning = m.yellow,
    info    = m.paleblue,
    hint    = m.purple,
}

local M = {
    colors = { git = git, lsp = lsp },
    statusline = {
        normal   = { a = { fg = e.bg, bg = e.accent, gui = "bold" }, b = { fg = e.title, bg = e.bg_alt }, c = { fg = e.fg, bg = e.selection } },
        insert   = { a = { fg = e.bg, bg = m.green,  gui = "bold" }, b = { fg = e.title, bg = e.bg_alt } },
        visual   = { a = { fg = e.bg, bg = m.purple, gui = "bold" }, b = { fg = e.title, bg = e.bg_alt } },
        replace  = { a = { fg = e.bg, bg = m.red,    gui = "bold" }, b = { fg = e.title, bg = e.bg_alt } },
        command  = { a = { fg = e.bg, bg = m.yellow, gui = "bold" }, b = { fg = e.title, bg = e.bg_alt } },
        inactive = { a = { fg = e.disabled, bg = "none" }, b = { fg = e.disabled, bg = "none" }, c = { fg = e.disabled, bg = "none" } },
    },
}

local highlights = {
    -- Editor UI
    Normal           = { fg = e.fg, bg = bg },
    NormalFloat      = { fg = e.fg, bg = bg },
    FloatBorder      = { fg = e.border, bg = bg },
    ColorColumn      = { bg = e.active },
    Conceal          = { fg = e.disabled },
    CursorLine       = { bg = e.active },
    CursorColumn     = { link = "CursorLine" },
    LineNr           = { fg = e.line_numbers },
    CursorLineNr     = { fg = e.accent },
    SignColumn       = { fg = e.fg },
    Folded           = { fg = e.disabled, bg = e.bg_alt, italic = true },
    FoldColumn       = { fg = m.blue },
    EndOfBuffer      = { fg = e.disabled },
    NonText          = { fg = e.disabled },
    Whitespace       = { fg = e.disabled },
    SpecialKey       = { fg = m.purple },
    Visual           = { bg = e.selection },
    Search           = { fg = e.bg, bg = e.title },
    IncSearch        = { fg = e.bg, bg = e.title, bold = true },
    CurSearch        = { fg = e.bg, bg = m.yellow, bold = true },
    MatchParen       = { fg = m.yellow, bold = true },
    Directory        = { fg = m.blue },
    Title            = { fg = m.cyan, bold = true },
    ModeMsg          = { fg = e.accent },
    MoreMsg          = { fg = e.accent },
    Question         = { fg = m.yellow },
    WarningMsg       = { fg = m.yellow },
    ErrorMsg         = { fg = lsp.error },
    OkMsg            = { fg = m.green },
    QuickFixLine     = { fg = e.highlight, bg = e.title, reverse = true },
    Pmenu            = { fg = e.fg, bg = e.border },
    PmenuSel         = { fg = e.bg_alt, bg = e.accent },
    PmenuSbar        = { bg = e.border },
    PmenuThumb       = { bg = e.fg },
    WildMenu         = { fg = m.orange, bold = true },
    StatusLine       = { fg = e.fg, bg = e.active },
    StatusLineNC     = { fg = e.disabled, bg = bg },
    TabLine          = { fg = e.fg },
    TabLineFill      = { fg = e.fg },
    TabLineSel       = { fg = e.bg, bg = e.accent, bold = true },
    WinBar           = { fg = e.fg, bg = bg, bold = true },
    WinBarNC         = { fg = e.disabled, bg = bg },
    WinSeparator     = { fg = e.border },
    DiffAdd          = { fg = git.added, reverse = true },
    DiffChange       = {},
    DiffDelete       = { fg = git.removed, reverse = true },
    DiffText         = { fg = git.modified, reverse = true },
    DiffTextAdd      = { fg = git.added, reverse = true },
    Added            = { fg = git.added },
    Changed          = { fg = git.modified },
    Removed          = { fg = git.removed },
    SpellBad         = { fg = m.red, italic = true, undercurl = true },
    SpellCap         = { fg = m.blue, italic = true, undercurl = true },
    SpellLocal       = { fg = m.cyan, italic = true, undercurl = true },
    SpellRare        = { fg = m.purple, italic = true, undercurl = true },

    -- Syntax
    Comment        = { fg = e.disabled, italic = true },
    SpecialComment = { link = "Comment" },
    Identifier     = { fg = e.fg },
    Function       = { fg = m.blue },
    Keyword        = { fg = m.purple },
    Conditional    = { fg = m.purple },
    Repeat         = { fg = m.purple },
    Label          = { fg = m.purple },
    Statement      = { fg = m.cyan },
    Operator       = { fg = m.cyan },
    Exception      = { fg = m.red },
    String         = { fg = m.green },
    Constant       = { fg = m.yellow },
    Number         = { fg = m.orange },
    Character      = { link = "Number" },
    Boolean        = { link = "Number" },
    Type           = { fg = m.purple },
    Structure      = { fg = m.purple },
    StorageClass   = { fg = m.cyan },
    Typedef        = { fg = m.red },
    Macro          = { fg = m.cyan },
    Include        = { link = "Macro" },
    PreProc        = { link = "Macro" },
    Special        = { fg = m.cyan },
    SpecialChar    = { fg = m.red },
    Tag            = { fg = m.red },
    Delimiter      = { fg = m.cyan },
    Debug          = { fg = m.red },
    Todo           = { fg = m.yellow, bold = true },
    Ignore         = { fg = e.disabled },
    Underlined     = { fg = e.link, underline = true },
    Error          = { fg = lsp.error, bold = true },

    -- Treesitter (overrides over Neovim's built-in capture links)
    ["@comment.error"]         = { fg = e.bg, bg = lsp.error },
    ["@comment.warning"]       = { fg = e.bg, bg = lsp.warning },
    ["@comment.hint"]          = { fg = e.bg, bg = lsp.hint },
    ["@comment.note"]          = { fg = e.bg, bg = lsp.info },
    ["@type.builtin"]          = { fg = m.purple },
    ["@variable"]              = { link = "Identifier" },
    ["@variable.builtin"]      = { link = "Keyword" },
    ["@variable.member"]       = { fg = e.fg_dark },
    ["@property"]              = { fg = e.fg_dark },
    ["@constructor"]           = { fg = m.blue },
    ["@function.builtin"]      = { link = "Function" },
    ["@keyword.import"]        = { link = "Include" },
    ["@keyword.exception"]     = { link = "Exception" },
    ["@keyword.directive"]     = { fg = m.cyan },
    ["@keyword.modifier"]      = { fg = m.cyan },
    ["@constant.builtin"]      = { fg = m.yellow },
    ["@constant.macro"]        = { fg = m.cyan },
    ["@module"]                = { fg = m.yellow },
    ["@label"]                 = { fg = m.yellow },
    ["@string.regexp"]         = { fg = m.yellow },
    ["@string.special"]        = { fg = e.fg_dark },
    ["@string.special.symbol"] = { fg = m.yellow },
    ["@markup.heading.1.delimiter.vimdoc"] = { fg = e.bg, bg = bg, sp = e.fg_dark, underdouble = true, nocombine = true },
    ["@markup.heading.2.delimiter.vimdoc"] = { fg = e.bg, bg = bg, sp = e.fg_dark, underline = true, nocombine = true },
    ["@markup.link"]           = { link = "Tag" },
    ["@markup.link.url"]       = { fg = e.link },
    ["@markup.math"]           = { fg = m.blue },
    ["@markup.raw"]            = { fg = m.purple },
    ["@markup.list"]           = { link = "Special" },
    ["@markup.list.checked"]   = { fg = m.green },
    ["@markup.environment"]    = { fg = m.red },
    ["@tag.delimiter"]         = { fg = m.cyan },
    ["@tag.attribute"]         = { fg = m.purple },

    -- Diagnostics & LSP
    DiagnosticError          = { fg = lsp.error },
    DiagnosticWarn           = { fg = lsp.warning },
    DiagnosticInfo           = { fg = lsp.info },
    DiagnosticHint           = { fg = lsp.hint },
    DiagnosticOk             = { fg = m.green },
    DiagnosticUnderlineError = { undercurl = true, sp = lsp.error },
    DiagnosticUnderlineWarn  = { undercurl = true, sp = lsp.warning },
    DiagnosticUnderlineInfo  = { undercurl = true, sp = lsp.info },
    DiagnosticUnderlineHint  = { undercurl = true, sp = lsp.hint },
    DiagnosticUnderlineOk    = { undercurl = true, sp = m.green },
    LspReferenceText         = { bg = e.selection },
    LspCodeLens              = { italic = true, fg = lsp.hint, sp = lsp.hint },
    LspInlayHint             = { italic = true, fg = e.disabled },
}

function M.apply()
    if vim.g.colors_name then
        vim.cmd.highlight("clear")
    end
    if vim.fn.exists("syntax_on") == 1 then
        vim.cmd.syntax("reset")
    end
    vim.g.colors_name = "slither"

    for group, spec in pairs(highlights) do
        vim.api.nvim_set_hl(0, group, spec)
    end

    if not firenvim then
        for _, autocmd in ipairs(vim.api.nvim_get_autocmds({
            group = "nvim.terminal",
            event = "TermRequest",
        })) do
            if autocmd.desc == "Handles OSC foreground/background color requests" then
                vim.api.nvim_del_autocmd(autocmd.id)
            end
        end
        vim.api.nvim_create_autocmd("TermRequest", {
            group = vim.api.nvim_create_augroup("slither.terminal-colors", { clear = true }),
            callback = function(event)
                local command = ({ ["\27]10;?"] = 10, ["\27]11;?"] = 11 })[event.data.sequence]
                local channel = vim.bo[event.buf].channel
                if not command or channel == 0 then return end

                local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
                local color = command == 10 and (normal.fg or 0xd3dae3) or (normal.bg or 0x182030)
                vim.api.nvim_chan_send(channel, string.format(
                    "\27]%d;rgb:%04x/%04x/%04x%s",
                    command,
                    math.floor(color / 0x10000) % 0x100 * 0x101,
                    math.floor(color / 0x100) % 0x100 * 0x101,
                    color % 0x100 * 0x101,
                    event.data.terminator
                ))
            end,
        })
    end
end

return M
