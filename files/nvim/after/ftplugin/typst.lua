local function select_math(inner)
    local parser = vim.treesitter.get_parser(0)
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    local node = parser and parser:parse()[1]:root():named_descendant_for_range(row - 1, col, row - 1, col + 1)
    while node and node:type() ~= "math" do node = node:parent() end
    if node and inner then
        node = vim.iter(node:named_children()):find(function(child) return child:type() == "formula" end)
    end
    if node then
        local start_row, start_col, end_row, end_col = node:range()
        vim.cmd.normal({ "\27", bang = true })
        vim.fn.cursor(start_row + 1, start_col + 1)
        vim.cmd.normal({ "v", bang = true })
        vim.fn.cursor(end_row + 1, end_col + (vim.o.selection == "exclusive" and 1 or 0))
    elseif vim.startswith(vim.fn.mode(1), "no") then
        vim.api.nvim_feedkeys("\27", "nix!", false)
    end
end

vim.keymap.set({ "x", "o" }, "i$", function() select_math(true) end, { buf = 0 })
vim.keymap.set({ "x", "o" }, "a$", function() select_math(false) end, { buf = 0 })
