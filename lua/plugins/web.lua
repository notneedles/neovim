-- Web stack: TypeScript / TSX / TailwindCSS.
-- Auto-imported by lazy.nvim via { import = "plugins" } in init.lua.
-- Mirrors plugins/rust.lua. LSP servers are enabled in configs/lspconfig.lua;
-- this file installs their binaries and the matching treesitter parsers.

return {
  -----------------------------------------------------------------------------
  -- 1. Treesitter parsers (rust/toml live in plugins/rust.lua)
  -----------------------------------------------------------------------------
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "typescript",
        "tsx",
        "javascript",
        "jsdoc",
        "css",
        "html",
        "json", -- also used for jsonc files (there is no separate jsonc parser)
        "yaml",
        "markdown",
        "markdown_inline",
      })
    end,
  },

  -----------------------------------------------------------------------------
  -- 2. Auto-install LSP servers + formatters via Mason (reproducible).
  --    rust-analyzer / rustfmt come from rustup, so they're intentionally
  --    absent here.
  -----------------------------------------------------------------------------
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    event = "VeryLazy",
    opts = {
      ensure_installed = {
        "typescript-language-server", -- ts_ls
        "tailwindcss-language-server", -- tailwindcss
        -- vscode-langservers-extracted was split in the Mason registry:
        "eslint-lsp", -- vscode-eslint-language-server
        "css-lsp", -- vscode-css-language-server (cssls)
        "html-lsp", -- vscode-html-language-server (html)
        "json-lsp", -- vscode-json-language-server (jsonls)
        "prettierd", -- fast formatter daemon
        "prettier", -- fallback when prettierd is unavailable
        -- NOTE: stylua is NOT here on purpose. Mason fetches it as a .zip and
        -- this host has no `unzip`, so it comes from `cargo install stylua`
        -- instead (lives in ~/.cargo/bin, already on PATH). To let Mason manage
        -- it: `sudo apt install -y unzip`, then add "stylua" back here.
      },
      run_on_start = true,
      auto_update = false,
    },
  },
}
