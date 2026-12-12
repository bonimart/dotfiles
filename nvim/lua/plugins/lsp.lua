return {
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                python = {
                    "ruff_fix",
                    "ruff_format",
                    "ruff_organize_imports",
                },
            },
            format_on_save = {
                -- These options will be passed to conform.format()
                timeout_ms = 500,
                lsp_format = "last",
            },
        }
    },
    {
        'neovim/nvim-lspconfig',
        config = function()
            vim.diagnostic.config({
                virtual_text = true,
                severity_sort = true,
            })

            vim.lsp.enable({ "ruff", "ty", "clangd","zls" })

            vim.api.nvim_create_autocmd('LspAttach', {
                callback = function(ev)
                    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
                    if client:supports_method("textDocument/completion") then
                        vim.lsp.completion.enable(true, client.id, ev.buf, {
                            autotrigger = true,
                            convert = function(item) return { menu = "" } end,
                        })
                    end
                    local map_opts = { buffer = ev.buf, remap = false }
                    vim.keymap.set("n", "gd", vim.lsp.buf.definition, map_opts)
                    vim.keymap.set("n", "<leader>vd", vim.diagnostic.open_float, map_opts)
                    vim.keymap.set("n", "<leader>vca", vim.lsp.buf.code_action, map_opts)
                end,
            })
        end
    },
}
