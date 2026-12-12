return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    spec = {
      { "<leader>f", group = "find (telescope)" },
      { "<leader>r", group = "run" },
      { "<leader>c", group = "core" },
      { "<leader>d", group = "debug" },
      { "<leader>g", group = "git" },
      { "<leader>x", group = "Fehlerliste (trouble)" },
    },
  },
}
