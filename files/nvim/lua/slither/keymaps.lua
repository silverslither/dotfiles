vim.g.no_man_maps = true

-- for leader
vim.keymap.set({ "n", "x" }, "<C-Space>", "<Space>", { remap = true })

-- movement
vim.keymap.set("n", "j", function()
    return vim.v.count == 0 and "gj" or "j"
end, { expr = true })
vim.keymap.set("n", "k", function()
    return vim.v.count == 0 and "gk" or "k"
end, { expr = true })
vim.keymap.set({ "n", "x", "o" }, "0", "g0")
vim.keymap.set({ "n", "x", "o" }, { "^", "-" }, "g^")
vim.keymap.set({ "n", "x", "o" }, { "$", "+" }, "g$")

vim.keymap.set("n", "gj", function()
    return vim.v.count == 0 and "j" or "gj"
end, { expr = true })
vim.keymap.set("n", "gk", function()
    return vim.v.count == 0 and "k" or "gk"
end, { expr = true })
vim.keymap.set({ "n", "x", "o" }, "g0", "0")
vim.keymap.set({ "n", "x", "o" }, { "g^", "g-" }, "^")
vim.keymap.set({ "n", "x", "o" }, { "g$", "g+" }, "$")

local function H()
    if vim.v.cascading then return end
    vim.cmd("norm! " .. math.max(1, math.floor(0.5 * vim.fn.getwininfo(vim.fn.win_getid())[1].height - 1)) .. "gkzzm'")
end
local function L()
    if vim.v.cascading then return end
    vim.cmd("norm! " .. math.max(1, math.floor(0.5 * vim.fn.getwininfo(vim.fn.win_getid())[1].height - 1)) .. "gjzzm'")
end
vim.keymap.set({ "n", "x" }, { "<C-u>", "H" }, H)
vim.keymap.set({ "n", "x" }, { "<C-d>", "L" }, L)

vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- editing
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set({ "n", "x" }, "<leader>s", function()
    local mode = vim.fn.mode()
    local normal, blockwise = mode == "n", mode == "\22"
    local lines = normal and { vim.fn.expand("<cword>") }
        or vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), { type = mode })

    if blockwise then
        lines = vim.iter(lines):filter(function(line) return line ~= "" end):unique():totable()
        table.sort(lines, function(a, b) return #a > #b end)
    end
    if #lines == 0 or (#lines == 1 and lines[1] == "" and mode ~= "V") then return end

    local pattern = vim.iter(lines):map(function(line)
        return (vim.fn.escape(line, [[\/]]):gsub("%c", function(char)
            return ([[\%%x%02x]]):format(char == "\n" and 0 or char:byte())
        end))
    end):join(blockwise and [[\|]] or [[\n]])
    local wrappers = { n = [[\<%s\>]], V = [[\^%s\$]], ["\22"] = [[\%%(%s\)]] }
    pattern = (wrappers[mode] or "%s"):format(pattern)

    local special = vim.o.magic and [[\/&~]] or [[\/]]
    local controls = { ["\n"] = [[\n]], ["\r"] = "\\\r", ["\t"] = [[\t]] }
    local replacement = blockwise and [[\0]] or vim.iter(lines):map(function(line)
        return (vim.fn.escape(line, special):gsub("[\n\r\t]", controls))
    end):join([[\r]])

    local command = [[%s/\V]] .. pattern .. "/" .. replacement
    local flags = vim.o.gdefault and "/I" or "/gI"
    vim.api.nvim_create_autocmd("CmdlineEnter", {
        pattern = ":",
        once = true,
        callback = function() vim.fn.setcmdline(command .. flags, #command + 1) end,
    })
    vim.api.nvim_feedkeys(normal and ":" or vim.keycode("<Esc>:"), "ni", false)
end)

vim.keymap.set({ "n", "x" }, "<leader>y", "\"+y")
vim.keymap.set("n", "<leader>Y", "\"+y$")

vim.keymap.set({ "n", "x" }, "<leader>p", "\"+p")
vim.keymap.set({ "n", "x" }, "<leader>P", "\"+P")

vim.keymap.set({ "n", "x" }, "<leader>d", "\"_d")
vim.keymap.set("n", "<leader>D", "\"_d$")

-- tab navigation
vim.keymap.set("n", "<leader>tn", vim.cmd.tabnew)
vim.keymap.set("n", "<leader>tc", vim.cmd.tabclose)
vim.keymap.set("n", "<leader>ts", function() vim.cmd("tab split") end)
vim.keymap.set("n", "<leader>t-", "<Cmd>-tabmove<CR>")
vim.keymap.set("n", "<leader>t+", "<Cmd>+tabmove<CR>")

vim.keymap.set("t", "<Esc><leader>tn", vim.cmd.tabnew)
vim.keymap.set("t", "<Esc><leader>tc", vim.cmd.tabclose)
vim.keymap.set("t", "<Esc><leader>ts", function() vim.cmd("tab split") end)
vim.keymap.set("t", "<Esc><leader>t-", "<Cmd>-tabmove<CR>")
vim.keymap.set("t", "<Esc><leader>t+", "<Cmd>+tabmove<CR>")

for i = 1, 10 do
    local k = i % 10
    vim.keymap.set("n", "<leader>" .. k, i .. "gt")
    vim.keymap.set("t", "<Esc><leader>" .. k, "<C-\\><C-n>" .. i .. "gt")
    vim.keymap.set("t", "<C-Space>" .. k, "<C-\\><C-n>" .. i .. "gt")
end

-- window navigation
vim.keymap.set({ "n", "x", "o" }, "<C-w>", "<nop>", { nowait = true })
vim.keymap.set({ "n", "x", "o" }, "<C-w>+", "<C-w>+")
vim.keymap.set({ "n", "x", "o" }, "<C-w>-", "<C-w>-")
vim.keymap.set({ "n", "x", "o" }, "<C-w><", "<C-w><")
vim.keymap.set({ "n", "x", "o" }, "<C-w>>", "<C-w>>")
vim.keymap.set({ "n", "x", "o" }, "<C-w>=", "<C-w>=")

vim.keymap.set({ "n", "x", "o" }, "<C-h>", "<C-w>h")
vim.keymap.set({ "n", "x", "o" }, "<C-w>h", "<C-w>H")
vim.keymap.set("t", "<C-h>", "<C-\\><C-n><C-w>h")
vim.keymap.set("t", "<C-w>h", "<C-\\><C-n><C-w>H")

vim.keymap.set({ "n", "x", "o" }, "<C-j>", "<C-w>j")
vim.keymap.set({ "n", "x", "o" }, "<C-w>j", "<C-w>J")
vim.keymap.set("t", "<C-j>", "<C-\\><C-n><C-w>j")
vim.keymap.set("t", "<C-w>j", "<C-\\><C-n><C-w>J")

vim.keymap.set({ "n", "x", "o" }, "<C-k>", "<C-w>k")
vim.keymap.set({ "n", "x", "o" }, "<C-w>k", "<C-w>K")
vim.keymap.set("t", "<C-k>", "<C-\\><C-n><C-w>k")
vim.keymap.set("t", "<C-w>k", "<C-\\><C-n><C-w>K")

vim.keymap.set({ "n", "x", "o" }, "<C-l>", "<C-w>l")
vim.keymap.set({ "n", "x", "o" }, "<C-w>l", "<C-w>L")
vim.keymap.set("t", "<C-l>", "<C-\\><C-n><C-w>l")
vim.keymap.set("t", "<C-w>l", "<C-\\><C-n><C-w>L")

vim.keymap.set({ "n", "x", "o" }, "<C-w>r", "<C-w>r")
vim.keymap.set({ "n", "x", "o" }, "<C-w>R", "<C-w>R")

vim.keymap.set({ "n", "x", "o" }, { "<C-w>s", "<C-w><C-s>" }, vim.cmd.vsplit)

vim.keymap.set({ "n", "x", "o" }, { "<C-w>t", "<C-w><C-t>" }, "<C-w>T")

vim.keymap.set({ "n", "x", "o" }, "<C-w>c", "<C-w>c")
vim.keymap.set({ "n", "x", "o" }, "<C-w><C-c>", "<C-w><C-c>")

vim.keymap.set({ "n", "x", "o" }, "<C-w>o", "<C-w>o")
vim.keymap.set({ "n", "x", "o" }, "<C-w><C-o>", "<C-w><C-o>")

vim.keymap.set({ "n", "x", "o" }, { "<C-w>n", "<C-w><C-n>" }, vim.cmd.vnew)

vim.keymap.set({ "n", "x", "o" }, "<C-w>w", "<C-w>w")
vim.keymap.set({ "n", "x", "o" }, "<C-w>W", "<C-w>W")
vim.keymap.set({ "n", "x", "o" }, "<C-w><C-w>", "<C-w><C-w>")

-- misc
vim.keymap.set("n", "<Backspace>", "<C-^>");
local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")
vim.keymap.set("n", "<Esc>", function()
    vim.cmd.noh()
    vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end)
vim.keymap.set({ "n", "i" }, "<F1>", "<nop>")
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>")
vim.keymap.set("t", "<Tab>", "<Tab>")
