return {
  "p00f/clangd_extensions.nvim",
  ft = { "c", "cpp" },
  opts = {
    inlay_hints = {
      inline = false,
    },
    ast = {
      role_icons = {
        type = "",
        declaration = "",
        expression = "",
        specifier = "",
        statement = "",
        ["template argument"] = "",
      },
    },
  },
  config = function(_, opts)
    require("clangd_extensions").setup(opts)

    vim.keymap.set("n", "<leader>ch", "<cmd>ClangdSwitchSourceHeader<cr>", { desc = "Switch source/header (clangd)" })
    vim.keymap.set("n", "<leader>cs", "<cmd>ClangdSymbolInfo<cr>", { desc = "Symbol info (clangd)" })
    vim.keymap.set("n", "<leader>ct", "<cmd>ClangdTypeHierarchy<cr>", { desc = "Type hierarchy (clangd)" })
  end,
}
