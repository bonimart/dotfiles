vim.g.tmux_navigator_no_mappings = 1
vim.pack.add({ "https://github.com/christoomey/vim-tmux-navigator" })
vim.keymap.set("n", "<M-h>", "<cmd>TmuxNavigateLeft<CR>", { silent = true })
vim.keymap.set("n", "<M-j>", "<cmd>TmuxNavigateDown<CR>", { silent = true })
vim.keymap.set("n", "<M-k>", "<cmd>TmuxNavigateUp<CR>", { silent = true })
vim.keymap.set("n", "<M-l>", "<cmd>TmuxNavigateRight<CR>", { silent = true })
