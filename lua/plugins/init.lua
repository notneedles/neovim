return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" }, -- load before save so format-on-save fires
    cmd = { "ConformInfo" },
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- nvim-treesitter (main branch): NvChad's build step (TSInstallAll) only reads
  -- table-style opts, so the ensure_installed lists extended in plugins/rust.lua
  -- and plugins/web.lua were never installed. Install the missing ones here
  -- (async; nothing to do once they are all present). Highlighting is started
  -- by NvChad's FileType autocmd (vim.treesitter.start) for installed parsers.
  {
    "nvim-treesitter/nvim-treesitter",
    config = function(_, opts)
      local ts = require "nvim-treesitter"
      ts.setup(opts)

      local installed = ts.get_installed()
      local missing = vim.tbl_filter(function(lang)
        return not vim.list_contains(installed, lang)
      end, opts.ensure_installed or {})
      if #missing == 0 then
        return
      end

      -- parsers are compiled locally: needs the tree-sitter CLI and a C compiler
      if vim.fn.executable "tree-sitter" == 1 then
        ts.install(missing)
      else
        vim.notify(
          "tree-sitter CLI not found, parsers not installed: " .. table.concat(missing, ", "),
          vim.log.levels.WARN
        )
      end
    end,
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  -- {
  -- 	"nvim-treesitter/nvim-treesitter",
  -- 	opts = {
  -- 		ensure_installed = {
  -- 			"vim", "lua", "vimdoc",
  --      "html", "css"
  -- 		},
  -- 	},
  -- },
}
