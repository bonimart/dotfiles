vim.pack.add({ { src = "https://github.com/lewis6991/gitsigns.nvim", name = "gitsigns" } })
require("gitsigns").setup({
    signs_staged_enable = true,
    numhl = false,
    linehl = false,
})
