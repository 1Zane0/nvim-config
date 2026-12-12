-- Fehleranzeige: Die volle Meldung erscheint unter der Zeile, in der der
-- Cursor steht. Rust-Fehler sind lang und lehrreich, so sieht man sie ganz.
vim.diagnostic.config({
  virtual_lines = { current_line = true },
  severity_sort = true,
  float = { border = "rounded", source = true },
})

-- Tasten fuer jede Sprache mit LSP. Neovim bringt schon mit:
-- K (Doku), grn (umbenennen), gra (Code-Aktion), grr (Verwendungen),
-- gri (Implementierung), [d / ]d (vorige/naechste Meldung), <C-w>d (Meldung im Fenster).
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local function map(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc })
    end
    map("gd", vim.lsp.buf.definition, "Zur Definition")
    map("gD", vim.lsp.buf.declaration, "Zur Deklaration")
    map("<leader>ci", function()
      local an = vim.lsp.inlay_hint.is_enabled({ bufnr = args.buf })
      vim.lsp.inlay_hint.enable(not an, { bufnr = args.buf })
    end, "Typ-Hinweise im Code an/aus")
  end,
})
