-- Configuration Rust pour NvChad
-- Auto-importé par lazy.nvim via { import = "plugins" } dans init.lua
--
--  rustaceanvim -> rust-analyzer (équivalent extension VSCode "rust-analyzer")
--  crates.nvim  -> gestion des crates (équivalent extension VSCode "crates"/"Dependi")

return {
  -----------------------------------------------------------------------------
  -- 1. rust-analyzer : LSP, inlay hints, runnables, expand macro, clippy...
  -----------------------------------------------------------------------------
  {
    "mrcjkb/rustaceanvim",
    version = "^9",
    lazy = false, -- le plugin gère lui-même son chargement (recommandé par son README)
    init = function()
      local nvchad = require "nvchad.configs.lspconfig"

      local function on_attach(client, bufnr)
        -- garde tous les mappings LSP de NvChad (gd, gr, <leader>ca, <leader>ra...)
        nvchad.on_attach(client, bufnr)

        -- inlay hints : types et noms de paramètres affichés en gris dans le code
        if vim.lsp.inlay_hint then
          vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
        end

        local map = vim.keymap.set
        local function opts(desc)
          return { buffer = bufnr, desc = "Rust " .. desc }
        end

        -- K : hover enrichi + actions contextuelles (appuyer 2x pour y entrer)
        map("n", "K", function()
          vim.cmd.RustLsp { "hover", "actions" }
        end, opts "hover + actions")

        -- code actions groupées de rust-analyzer
        map({ "n", "v" }, "<leader>ca", function()
          vim.cmd.RustLsp "codeAction"
        end, opts "code action")

        map("n", "<leader>rr", function() vim.cmd.RustLsp "runnables" end, opts "runnables")
        map("n", "<leader>rt", function() vim.cmd.RustLsp "testables" end, opts "testables")
        map("n", "<leader>rd", function() vim.cmd.RustLsp "debuggables" end, opts "debuggables")
        map("n", "<leader>rm", function() vim.cmd.RustLsp "expandMacro" end, opts "expand macro")
        map("n", "<leader>rc", function() vim.cmd.RustLsp "openCargo" end, opts "open Cargo.toml")
        map("n", "<leader>rD", function() vim.cmd.RustLsp "explainError" end, opts "explain error")
        map("n", "<leader>rp", function() vim.cmd.RustLsp "parentModule" end, opts "parent module")
        map("n", "<leader>rh", function()
          local enabled = vim.lsp.inlay_hint.is_enabled { bufnr = bufnr }
          vim.lsp.inlay_hint.enable(not enabled, { bufnr = bufnr })
        end, opts "toggle inlay hints")
      end

      vim.g.rustaceanvim = {
        server = {
          on_attach = on_attach,
          on_init = nvchad.on_init,
          capabilities = nvchad.capabilities,
          default_settings = {
            ["rust-analyzer"] = {
              cargo = {
                allFeatures = true,
                buildScripts = { enable = true },
              },
              -- clippy au lieu de "cargo check" : plus de diagnostics au save
              checkOnSave = true,
              check = {
                command = "clippy",
                extraArgs = { "--no-deps" },
              },
              procMacro = { enable = true },
              inlayHints = {
                chainingHints = { enable = true },
                parameterHints = { enable = true },
                typeHints = { enable = true },
                closingBraceHints = { enable = true, minLines = 25 },
              },
            },
          },
        },
      }
    end,
  },

  -----------------------------------------------------------------------------
  -- 2. crates.nvim : versions des crates dans Cargo.toml (façon VSCode)
  -----------------------------------------------------------------------------
  {
    "saecki/crates.nvim",
    tag = "stable",
    event = { "BufRead Cargo.toml" },
    opts = {
      completion = {
        crates = { -- recherche de noms de crates sur crates.io
          enabled = true,
          max_results = 8,
          min_chars = 3,
        },
      },
      lsp = {
        enabled = true,
        actions = true, -- code actions (upgrade...) via <leader>ca
        completion = true, -- versions/features/noms de crates dans nvim-cmp (source nvim_lsp)
        hover = true, -- K affiche les infos du crate
      },
    },
    config = function(_, opts)
      local crates = require "crates"
      crates.setup(opts)

      -- mappings actifs uniquement dans Cargo.toml
      local function set_keymaps(bufnr)
        local map = vim.keymap.set
        local function o(desc)
          return { buffer = bufnr, desc = "Crates " .. desc }
        end

        map("n", "<leader>cv", crates.show_versions_popup, o "versions disponibles")
        map("n", "<leader>cf", crates.show_features_popup, o "features")
        map("n", "<leader>cd", crates.show_dependencies_popup, o "dépendances")
        map("n", "<leader>cu", crates.update_crate, o "update crate")
        map("v", "<leader>cu", crates.update_crates, o "update crates")
        map("n", "<leader>cU", crates.upgrade_crate, o "upgrade crate (dernière version)")
        map("v", "<leader>cU", crates.upgrade_crates, o "upgrade crates")
        map("n", "<leader>cA", crates.upgrade_all_crates, o "upgrade TOUS les crates")
        map("n", "<leader>ct", crates.toggle, o "toggle affichage des versions")
        map("n", "<leader>cr", crates.reload, o "recharger les infos")
        map("n", "<leader>cR", crates.open_repository, o "ouvrir le dépôt")
        map("n", "<leader>cD", crates.open_documentation, o "ouvrir docs.rs")
        map("n", "<leader>cC", crates.open_crates_io, o "ouvrir crates.io")
        map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, o "code action")
      end

      vim.api.nvim_create_autocmd("BufRead", {
        group = vim.api.nvim_create_augroup("CratesKeymaps", { clear = true }),
        pattern = "Cargo.toml",
        callback = function(args)
          set_keymaps(args.buf)
        end,
      })

      -- cas du tout premier Cargo.toml ouvert (autocmd créée après le BufRead)
      if vim.fn.expand "%:t" == "Cargo.toml" then
        set_keymaps(vim.api.nvim_get_current_buf())
      end
    end,
  },

  -----------------------------------------------------------------------------
  -- 3. coloration syntaxique Rust + TOML
  -----------------------------------------------------------------------------
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "rust", "toml" })
    end,
  },
}
