-- Werkzeuge fuer jede Sprache: Git am Rand, Fehlerliste, LSP-Fortschritt.
return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local function map(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
        end
        map("]h", function() gs.nav_hunk("next") end, "Git: naechste Aenderung")
        map("[h", function() gs.nav_hunk("prev") end, "Git: vorige Aenderung")
        map("<leader>gp", gs.preview_hunk, "Aenderung ansehen")
        map("<leader>gs", gs.stage_hunk, "Aenderung stagen")
        map("<leader>gr", gs.reset_hunk, "Aenderung verwerfen")
        map("<leader>gb", gs.blame_line, "Wer hat die Zeile geaendert")
        map("<leader>gd", gs.diffthis, "Diff zum letzten Commit")
      end,
    },
  },
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {},
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Alle Fehler und Warnungen" },
      { "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Fehler in dieser Datei" },
      { "<leader>xs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbole der Datei" },
    },
  },
  {
    -- Zeigt unten rechts, was der Sprachserver gerade tut
    -- (rust-analyzer indexiert beim ersten Oeffnen eine Weile)
    "j-hui/fidget.nvim",
    event = "LspAttach",
    opts = {},
  },
}
