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
-- providers cannot reach the local machine. Route *copies* out through OSC 52,
-- which the terminal carries back to the local clipboard over the SSH stream.
--
-- Paste is deliberately NOT routed through OSC 52: reading the clipboard that
-- way needs the terminal to answer a clipboard-*read* query, which almost every
-- terminal refuses for security — so the query just hung and every paste came
-- back empty (the bug). Instead we hand the editor the text we last copied
-- (cached below), so `p` / `"+p` are instant. To paste something copied on the
-- *local* machine, use the terminal's paste (Ctrl/Cmd+Shift+V, or Shift +
-- right-click): it injects the text directly and bracketed-paste handles it.
if vim.env.SSH_CONNECTION ~= nil or vim.env.SSH_TTY ~= nil then
  local osc52 = require "vim.ui.clipboard.osc52"
  local cache = { ["+"] = { { "" }, "v" }, ["*"] = { { "" }, "v" } }
  local function copy(reg)
    local send = osc52.copy(reg)
    return function(lines, regtype)
      cache[reg] = { lines, regtype }
      send(lines, regtype)
    end
  end
  local function paste(reg)
    return function()
      return cache[reg]
    end
  end
  vim.g.clipboard = {
    name = "OSC 52",
    copy = { ["+"] = copy "+", ["*"] = copy "*" },
    paste = { ["+"] = paste "+", ["*"] = paste "*" },
  }
end

vim.opt.clipboard = "unnamedplus"
