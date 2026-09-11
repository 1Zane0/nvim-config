return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    spec = {
      { "<leader>f", group = "find (telescope)" },
      { "<leader>r", group = "run" },
      { "<leader>c", group = "core" },
    },
  },
}
