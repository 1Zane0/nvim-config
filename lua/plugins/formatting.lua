return {
  {
    "stevearc/conform.nvim",
    config = function()
      require("conform").setup({
        formatters_by_ft = {
          javascript = { "prettier" },
          javascriptreact = { "prettier" },
          typescript = { "prettier" },
          typescriptreact = { "prettier" },
          python = { "ruff_format" },
          c = { "clang_format" },
          cpp = { "clang_format" },
          rust = { "rustfmt" },
        },
        format_on_save = { timeout_ms = 500 },
      })
    end,
  },
}

