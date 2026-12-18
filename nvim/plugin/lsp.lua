vim.pack.add({
    "https://github.com/stevearc/conform.nvim",
    "https://github.com/folke/lazydev.nvim",
    "https://github.com/neovim/nvim-lspconfig",
})

require("conform").setup({
    formatters_by_ft = { python = { "ruff_fix", "ruff_format", "ruff_organize_imports" } },
    format_on_save = { timeout_ms = 500, lsp_format = "fallback" },
})
require("lazydev").setup({
    library = { { path = "${3rd}/luv/library", words = { "vim%.uv" } } },
})

vim.diagnostic.config({ virtual_text = true, severity_sort = true })
vim.lsp.enable({ "ruff", "ty", "clangd", "zls", "lua_ls", "kotlin_lsp" })

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(ev)
        local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
        if client:supports_method("textDocument/completion") then
            vim.lsp.completion.enable(true, client.id, ev.buf, {
                autotrigger = true,
                convert = function(item) return { menu = "" } end,
            })
        end
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = ev.buf })
    end,
})
