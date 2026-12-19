-- vimtex reads these on load, so set them before vim.pack.add
vim.g.vimtex_view_general_viewer = "okular"
vim.g.vimtex_view_general_options = "--unique file:@pdf\\#src:@line@tex"
vim.g.vimtex_compiler_method = "latexmk"
vim.g.vimtex_compiler_latexmk_engines = {
    _ = "-xelatex",
}

vim.pack.add({ "https://github.com/lervag/vimtex" })
