-- Debugger: nvim-dap mit codelldb (Rust, C, C++).
-- Rust: <leader>rd (rustaceanvim) startet die Sitzung, danach steuern F5 & Co.
-- C/C++: Haltepunkt setzen, F5, Pfad zum fertig gebauten Programm angeben.
return {
  {
    "mfussenegger/nvim-dap",
    event = "VeryLazy",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "williamboman/mason.nvim",
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")
      dapui.setup()

      -- codelldb einmalig ueber Mason holen, auch auf einem frischen Rechner
      local ok, registry = pcall(require, "mason-registry")
      if ok then
        registry.refresh(function()
          local found, pkg = pcall(registry.get_package, "codelldb")
          if found and not pkg:is_installed() then
            vim.notify("Installiere codelldb (Debugger) ueber Mason ...")
            pkg:install()
          end
        end)
      end

      local is_win = vim.fn.has("win32") == 1
      local codelldb = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension/adapter/codelldb"
        .. (is_win and ".exe" or "")

      dap.adapters.codelldb = {
        type = "executable",
        command = codelldb,
        options = { detached = not is_win },
      }
      dap.configurations.cpp = {
        {
          name = "Programm starten (codelldb)",
          type = "codelldb",
          request = "launch",
          program = function()
            return vim.fn.input("Pfad zum Programm: ", vim.fn.getcwd() .. "/", "file")
          end,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
        },
      }
      dap.configurations.c = dap.configurations.cpp

      -- Die Oberflaeche oeffnet und schliesst sich mit der Sitzung
      dap.listeners.before.attach.dapui = function() dapui.open() end
      dap.listeners.before.launch.dapui = function() dapui.open() end
      dap.listeners.before.event_terminated.dapui = function() dapui.close() end
      dap.listeners.before.event_exited.dapui = function() dapui.close() end

      vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
      vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticWarn" })
      vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticOk", linehl = "Visual" })

      local function map(lhs, rhs, desc)
        vim.keymap.set("n", lhs, rhs, { desc = desc })
      end
      -- F11 faengt Windows Terminal fuer Vollbild ab, dafuer gibt es <leader>di
      map("<F5>", dap.continue, "Debug: starten/weiter")
      map("<F10>", dap.step_over, "Debug: Schritt ueber")
      map("<F11>", dap.step_into, "Debug: Schritt hinein")
      map("<F12>", dap.step_out, "Debug: Schritt heraus")
      map("<leader>dc", dap.continue, "starten/weiter")
      map("<leader>dn", dap.step_over, "Schritt ueber (next)")
      map("<leader>di", dap.step_into, "Schritt hinein")
      map("<leader>do", dap.step_out, "Schritt heraus")
      map("<leader>db", dap.toggle_breakpoint, "Haltepunkt an/aus")
      map("<leader>dB", function() dap.set_breakpoint(vim.fn.input("Bedingung: ")) end, "Haltepunkt mit Bedingung")
      map("<leader>dl", dap.run_last, "letzte Sitzung wiederholen")
      map("<leader>dr", dap.repl.toggle, "REPL an/aus")
      map("<leader>du", dapui.toggle, "Oberflaeche an/aus")
      map("<leader>de", function() dapui.eval() end, "Ausdruck unter dem Cursor auswerten")
      map("<leader>dq", dap.terminate, "Sitzung beenden")
    end,
  },
}
