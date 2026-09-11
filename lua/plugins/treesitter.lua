return {
    'nvim-treesitter/nvim-treesitter',
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").setup({
            highlight = {
                enable = false,
            },
            indent = { enable = true },
            ensure_installed = {
                "lua",
                "python",
                "c",
                "cpp",
                "cmake",
                "json",
            },
            auto_install = false,
        })
    end
}
