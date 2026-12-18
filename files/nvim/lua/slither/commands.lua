local augroup = vim.api.nvim_create_augroup("slither", { clear = true })

vim.api.nvim_create_autocmd("ModeChanged", {
    group = augroup,
    callback = function() vim.schedule(vim.cmd.redrawstatus) end
})

vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
    group = augroup,
    callback = function()
        if vim.api.nvim_win_get_config(vim.api.nvim_get_current_win()).relative ~= "" then return end
        vim.opt_local.statusline = vim.g.active_statusline
    end
})

vim.api.nvim_create_autocmd({ "WinLeave", "BufLeave" }, {
    group = augroup,
    callback = function()
        if vim.api.nvim_win_get_config(vim.api.nvim_get_current_win()).relative ~= "" then return end
        vim.opt_local.statusline = vim.g.inactive_statusline
    end
})

vim.api.nvim_create_autocmd("BufReadPre", {
    group = augroup,
    callback = function(args)
        local bufnr = args.buf
        local name = vim.api.nvim_buf_get_name(bufnr)
        local stat = name ~= "" and vim.uv.fs_stat(name) or nil
        if not stat or stat.type ~= "file" or stat.size < 1024 then return end

        if stat.size < 2 * 1024 * 1024 then
            local f = io.open(name, "rb")
            if not f then return end
            local data = f:read("*a")
            f:close()
            local lines = select(2, data:gsub("\n", "")) + 1
            if stat.size / lines < 1024 then return end
        end

        vim.api.nvim_create_autocmd("LspAttach", {
            buf = bufnr,
            callback = function(ev)
                vim.schedule(function()
                    vim.lsp.buf_detach_client(bufnr, ev.data.client_id)
                end)
            end,
        })

        vim.schedule(function()
            if not vim.api.nvim_buf_is_valid(bufnr) then return end
            vim.treesitter.stop(bufnr)
            vim.bo[bufnr].swapfile = false
            vim.bo[bufnr].undoreload = 0
            for _, win in ipairs(vim.fn.win_findbuf(bufnr)) do
                vim.wo[win].foldmethod = "manual"
                vim.wo[win].list = false
            end
        end)
    end
})

vim.api.nvim_create_user_command("Redir", function(ctx)
    local out = vim.api.nvim_exec2(ctx.args, { output = true }).output
    vim.cmd.new()
    vim.api.nvim_buf_set_lines(0, 0, -1, false, out)
    vim.bo.modified = false
    vim.bo.filetype = "text"
end, { nargs = "+", complete = "command" })

vim.api.nvim_create_user_command("MergeCompileCommands", function()
    local root = vim.fn.getcwd()
    local output = vim.fs.normalize(root .. "/compile_commands.json")

    local databases = vim.tbl_filter(function(path)
        return vim.fs.normalize(path) ~= output
    end, vim.fn.glob(root .. "/**/compile_commands.json", false, true))

    table.sort(databases)

    if #databases == 0 then
        vim.notify("No compile_commands.json files found", vim.log.levels.WARN)
        return
    end

    local merged, indices = {}, {}

    local function absolute(path, base)
        if not path:match("^/") then
            path = base .. "/" .. path
        end
        return vim.fs.normalize(path)
    end

    for _, db in ipairs(databases) do
        local ok, entries = pcall(
            vim.json.decode,
            table.concat(vim.fn.readfile(db), "\n")
        )

        if not ok or type(entries) ~= "table" then
            vim.notify("Invalid database: " .. db, vim.log.levels.ERROR)
            return
        end

        for _, entry in ipairs(entries) do
            local dir = absolute(entry.directory, vim.fs.dirname(db))
            local file = absolute(entry.file, dir)

            entry.directory = dir
            entry.file = file

            if indices[file] then
                merged[indices[file]] = entry
            else
                merged[#merged + 1] = entry
                indices[file] = #merged
            end
        end
    end

    vim.fn.writefile(
        { vim.json.encode(merged) },
        root .. "/compile_commands.json"
    )

    vim.notify(
        string.format("Merged %d databases, %d files", #databases, #merged)
    )
end, {})
