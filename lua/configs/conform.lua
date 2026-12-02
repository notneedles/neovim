-- Auto-format on save. Formatter binaries are installed via Mason
-- (see plugins/web.lua); rustfmt/stylua come from rustup/Mason.
local prettier = { "prettierd", "prettier", stop_after_first = true }

local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    rust = { "rustfmt" },

    -- web stack -> prettier (prettierd daemon first for speed, prettier as fallback)
    javascript = prettier,
    javascriptreact = prettier,
    typescript = prettier,
    typescriptreact = prettier,
    css = prettier,
    scss = prettier,
    html = prettier,
    json = prettier,
    jsonc = prettier,
    yaml = prettier,
    markdown = prettier,
  },

  -- Format on save, using the formatter above. Filetypes with no formatter
  -- fall back to the LSP's own formatter (e.g. for languages added later).
  format_on_save = function(bufnr)
    -- escape hatch: :FormatDisable (global) / :FormatDisable! (this buffer)
    if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
      return
    end
    return { timeout_ms = 2000, lsp_format = "fallback" }
  end,
}

return options
