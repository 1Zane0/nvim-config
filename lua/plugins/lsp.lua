return {
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
    config = function()
      -- Java- und C#-Server laufen nur, wenn Java bzw. .NET installiert ist.
      -- Ohne sie wuerde Mason bei jedem Start vergeblich installieren.
      local hat_java = vim.fn.executable("java") == 1
      local hat_dotnet = vim.fn.executable("dotnet") == 1
      local server = { "ts_ls", "eslint", "pyright", "ruff", "clangd" }
      if hat_java then vim.list_extend(server, { "jdtls", "kotlin_language_server" }) end
      if hat_dotnet then table.insert(server, "omnisharp") end

      require("mason-lspconfig").setup({
        ensure_installed = server,
        automatic_installation = true,
        -- rust-analyzer startet rustaceanvim (plugins/rust.lua), nie ein zweites Mal von hier
        automatic_enable = { exclude = { "rust_analyzer" } },
      })

      vim.lsp.config("omnisharp", {
        cmd = { "omnisharp", "--languageserver", "--hostPID", tostring(vim.fn.getpid()) },
        root_markers = { ".sln", ".csproj" },
      })

      -- Tuned for Unreal Engine C++ codebases: UBT-generated compile_commands.json
      -- can be huge, .generated.h headers don't exist until UBT runs once, and
      -- clang-tidy is far too noisy on Epic's macro-heavy code (UCLASS/UPROPERTY/etc).
      vim.lsp.config("clangd", {
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy=false",
          "--completion-style=detailed",
          "--function-arg-placeholders",
          "--header-insertion=never",
          "--pch-storage=memory",
          "--all-scopes-completion",
          "-j=" .. tostring(math.max(1, (vim.uv or vim.loop).available_parallelism() - 2)),
        },
        root_markers = { ".clangd", "compile_commands.json", ".uproject", ".git" },
      })

      -- Kotlin für die Android-Fassung von Blockr. Der Server startet den
      -- Gradle-Build im Hintergrund, um den Klassenpfad zu ermitteln — deshalb
      -- muessen die Wurzelmarker die Gradle-Dateien treffen und nicht nur .git,
      -- sonst haengt er im Unterordner ohne Abhaengigkeiten.
      vim.lsp.config("kotlin_language_server", {
        root_markers = {
          "settings.gradle.kts",
          "settings.gradle",
          "build.gradle.kts",
          "build.gradle",
          ".git",
        },
      })

      vim.lsp.enable(server)
    end,
  },
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "L3MON4D3/LuaSnip",
    },
    config = function()
      local cmp = require("cmp")
      local ereignis = require("cmp.types").cmp.TriggerEvent.TextChanged

      -- Grundeinstellungen ohne den completion-Teil. Wird beim Umschalten
      -- vollstaendig neu uebergeben, damit Tastenbelegung und Quellen dabei
      -- nicht verlorengehen.
      local basis = {
        mapping = cmp.mapping.preset.insert({
          ["<Tab>"] = cmp.mapping.select_next_item(),
          ["<S-Tab>"] = cmp.mapping.select_prev_item(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
          -- Vorschlaege von Hand anfordern, auch wenn sie beim Tippen aus sind
          ["<C-Space>"] = cmp.mapping.complete(),
        }),
        sources = {
          { name = "nvim_lsp" },
          { name = "buffer" },
        },
      }

      -- Vorschlagsfenster beim Tippen. Standard: aus.
      vim.g.cmp_vorschlaege = false

      local function anwenden(an)
        vim.g.cmp_vorschlaege = an
        cmp.setup(vim.tbl_deep_extend("force", basis, {
          completion = { autocomplete = an and { ereignis } or false },
        }))
      end

      anwenden(false)

      vim.keymap.set("n", "<leader>cv", function()
        anwenden(not vim.g.cmp_vorschlaege)
        vim.notify("Vorschlaege beim Tippen: "
          .. (vim.g.cmp_vorschlaege and "an" or "aus"))
      end, { desc = "Vorschlaege beim Tippen an/aus" })
    end,
  },
}
