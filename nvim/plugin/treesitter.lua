vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local d = ev.data
        if d.spec.name == "nvim-treesitter" and (d.kind == "install" or d.kind == "update") then
            if not d.active then vim.cmd.packadd("nvim-treesitter") end
            vim.cmd("TSUpdate")
        end
    end,
})
vim.pack.add({ { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" } })

require("nvim-treesitter").install({ "python", "rust", "bash", "lua", "zig", "ini", "json", "yaml" })

vim.api.nvim_create_autocmd("FileType", {
    callback = function(args)
        if not pcall(vim.treesitter.start, args.buf) then return end
        vim.wo[0][0].foldmethod = "expr"
        vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
})
