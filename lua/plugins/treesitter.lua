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
            },
            auto_install = false,
        })
    end
}
