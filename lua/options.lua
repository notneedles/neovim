require "nvchad.options"

-- add yours here!

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!

-- Neovim 0.12 : vim.lsp.get_buffers_by_client_id est déprécié.
-- rustaceanvim et nvim-lspconfig l'appellent encore -> on le remplace
-- par l'implémentation moderne pour supprimer le warning.
vim.lsp.get_buffers_by_client_id = function(client_id)
  local client = vim.lsp.get_client_by_id(client_id)
  return client and vim.tbl_keys(client.attached_buffers) or {}
end

-- Remote SSH session: no $DISPLAY / xclip / wl-copy, so the usual clipboard
-- providers cannot reach the local machine. Route yanks through OSC 52,
-- which the terminal emulator carries back over the SSH stream.
if vim.env.SSH_CONNECTION ~= nil or vim.env.SSH_TTY ~= nil then
  vim.g.clipboard = {
    name = "OSC 52",
    copy = {
      ["+"] = require("vim.ui.clipboard.osc52").copy "+",
      ["*"] = require("vim.ui.clipboard.osc52").copy "*",
    },
    paste = {
      ["+"] = require("vim.ui.clipboard.osc52").paste "+",
      ["*"] = require("vim.ui.clipboard.osc52").paste "*",
    },
  }
end

vim.opt.clipboard = "unnamedplus"
