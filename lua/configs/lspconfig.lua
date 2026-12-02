require("nvchad.configs.lspconfig").defaults()

-- Servers enabled via lspconfig's built-in defaults. Binaries are installed
-- with Mason (see plugins/web.lua). Rust is intentionally NOT here: it is
-- handled by rustaceanvim (plugins/rust.lua), which owns rust-analyzer.
--
--   ts_ls        -> typescript / javascript / tsx / jsx
--   tailwindcss  -> Tailwind class IntelliSense (works in tsx, css, html...)
--   eslint       -> lint diagnostics + code actions (attaches only when the
--                   project has an eslint config; harmless otherwise)
--   html/cssls/jsonls -> shipped by vscode-langservers-extracted (same pkg as eslint)
local servers = {
  "html",
  "cssls",
  "jsonls",
  "ts_ls",
  "tailwindcss",
  "eslint",
}

vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
