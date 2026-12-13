vim.pack.add({ "https://github.com/echasnovski/mini.icons", "https://github.com/stevearc/oil.nvim" })
require("mini.icons").setup()
require("oil").setup({
    keymaps = {
        ["<C-h>"] = false, ["<C-l>"] = false, -- tmux-navigator
        ["<C-p>"] = false,                    -- fzf
        ["g~"] = false,
        ["~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
    },
})
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
