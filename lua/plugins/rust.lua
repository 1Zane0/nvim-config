-- Rust: rustaceanvim steuert rust-analyzer selbst. Deshalb steht
-- rust_analyzer NICHT in lsp.lua, sonst liefen zwei Server gleichzeitig.
-- rust-analyzer kommt aus der Rust-Installation (gleiche Version wie der
-- Compiler), nicht aus Mason.
return {
  {
    "mrcjkb/rustaceanvim",
    lazy = false, -- laedt sich selbst erst, wenn eine Rust-Datei offen ist
    init = function()
      vim.g.rustaceanvim = function()
        local cfg = {
          server = {
            on_attach = function(_, bufnr)
              local function map(lhs, rhs, desc)
                vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
              end
              map("K", function() vim.cmd.RustLsp({ "hover", "actions" }) end, "Rust: Doku mit Aktionen")
              map("<leader>rr", function() vim.cmd.RustLsp("runnables") end, "Rust: ausfuehren (cargo run ...)")
              map("<leader>rt", function() vim.cmd.RustLsp("testables") end, "Rust: Test auswaehlen und starten")
              map("<leader>rd", function() vim.cmd.RustLsp("debuggables") end, "Rust: im Debugger starten")
              map("<leader>re", function() vim.cmd.RustLsp("explainError") end, "Rust: Fehler erklaeren (rustc --explain)")
              map("<leader>rf", function() vim.cmd.RustLsp("renderDiagnostic") end, "Rust: Fehler wie cargo anzeigen")
              map("<leader>ra", function() vim.cmd.RustLsp("codeAction") end, "Rust: Code-Aktionen")
              map("<leader>ro", function() vim.cmd.RustLsp("openCargo") end, "Rust: Cargo.toml oeffnen")
            end,
            default_settings = {
              ["rust-analyzer"] = {
                -- Beim Speichern clippy statt nur cargo check: mehr Hinweise zum Lernen
                check = { command = "clippy" },
              },
            },
          },
        }

        -- Debugger: codelldb aus Mason (dap.lua installiert ihn bei Bedarf)
        local is_win = vim.fn.has("win32") == 1
        local ext = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension/"
        local codelldb = ext .. "adapter/codelldb" .. (is_win and ".exe" or "")
        local liblldb
        if is_win then
          liblldb = ext .. "lldb/bin/liblldb.dll"
        elseif vim.fn.has("mac") == 1 then
          liblldb = ext .. "lldb/lib/liblldb.dylib"
        else
          liblldb = ext .. "lldb/lib/liblldb.so"
        end
        if vim.fn.filereadable(codelldb) == 1 then
          cfg.dap = { adapter = require("rustaceanvim.config").get_codelldb_adapter(codelldb, liblldb) }
        end

        return cfg
      end
    end,
  },
  {
    "saecki/crates.nvim",
    event = { "BufRead Cargo.toml" },
    opts = {
      -- Versionen, Features und Updates direkt in der Cargo.toml
      lsp = { enabled = true, actions = true, completion = true, hover = true },
    },
  },
}
