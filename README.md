# neovim

My Neovim configuration, built on NvChad v2.5, for Rust and TypeScript/TSX/Tailwind work.
NvChad is loaded as a plugin; everything specific to this setup lives in `lua/`.

## Requirements

- Neovim 0.12 or later
- git
- A C compiler, `tar`, `curl` and the `tree-sitter` CLI (0.26.1 or later, from your package
  manager, not npm) to build the Tree-sitter parsers
- Node.js and npm: the web language servers and prettier/prettierd are npm packages installed by Mason
- A Rust toolchain via rustup, with the `rust-analyzer`, `rustfmt` and `clippy` components
  (`rustup component add rust-analyzer rustfmt clippy`)
- A Nerd Font in your terminal
- `stylua` for Lua formatting. It is not in the Mason list because Mason ships it as a .zip and
  needs `unzip`; install it with `cargo install stylua`, or install `unzip` and add `"stylua"`
  to the list in `lua/plugins/web.lua`

## Install

```sh
mv ~/.config/nvim ~/.config/nvim.bak   # back up an existing config, if any
git clone https://github.com/notneedles/neovim ~/.config/nvim
nvim
```

On first start lazy.nvim installs itself and all plugins, then NvChad builds its theme cache.
Once the UI is up, mason-tool-installer installs the language servers and formatters in the
background (`:Mason` shows progress). The missing Tree-sitter parsers are downloaded and compiled
in the background when nvim-treesitter first loads; reopen a file (`:e`) to get highlighting in
buffers that were already open.

## What is included

**Rust** (`lua/plugins/rust.lua`)
- rustaceanvim drives rust-analyzer, with NvChad's LSP mappings plus the Rust ones below
- `cargo clippy --no-deps` runs on save instead of `cargo check`
- Inlay hints are on by default (toggle with `<leader>rh`)
- crates.nvim in `Cargo.toml`: versions, features and crate-name completion, hover, code actions

**Web** (`lua/plugins/web.lua`, `lua/configs/lspconfig.lua`)
- Language servers: `ts_ls`, `tailwindcss`, `eslint`, `html`, `cssls`, `jsonls`, installed by Mason
- Parsers for TypeScript, TSX, JavaScript, JSDoc, CSS, HTML, JSON, YAML and Markdown

**Format on save** (`lua/configs/conform.lua`)
- conform.nvim: prettierd (falling back to prettier) for JS/TS/CSS/SCSS/HTML/JSON/YAML/Markdown,
  rustfmt for Rust, stylua for Lua; other filetypes fall back to the LSP formatter
- `:FormatDisable` turns it off everywhere, `:FormatDisable!` for the current buffer only,
  `:FormatEnable` turns it back on

**Clipboard** (`lua/options.lua`, `lua/mappings.lua`)
- Yanks go to the system clipboard (`unnamedplus`)
- Over SSH, copies are sent to your local clipboard with OSC 52. `p` inside Neovim pastes what you
  last copied in Neovim; to paste something copied on your local machine, use the terminal's paste
  (Ctrl/Cmd+Shift+V, or Shift + right-click)
- Right-click pastes the `+` register at the clicked position (normal and insert mode); over SSH
  that is the last text copied in Neovim

**Theme**: base46 `tokyonight`, set in `lua/chadrc.lua`.

## Keymaps

Leader is space. NvChad's default mappings also apply (`<leader>ch` opens its cheatsheet).

| Keys | Mode | Where | Action |
| --- | --- | --- | --- |
| `;` | n | everywhere | Enter command mode |
| `jk` | i | everywhere | Escape |
| right-click | n, i | everywhere | Paste the clipboard |
| `K` | n | Rust | Hover with actions (press twice to enter) |
| `<leader>ca` | n, v | Rust, Cargo.toml | Code action |
| `<leader>rr` / `<leader>rt` / `<leader>rd` | n | Rust | Runnables / testables / debuggables |
| `<leader>rm` | n | Rust | Expand macro |
| `<leader>rc` | n | Rust | Open Cargo.toml |
| `<leader>rD` | n | Rust | Explain error |
| `<leader>rp` | n | Rust | Parent module |
| `<leader>rh` | n | Rust | Toggle inlay hints |
| `<leader>cv` / `<leader>cf` / `<leader>cd` | n | Cargo.toml | Versions / features / dependencies popup |
| `<leader>cu` | n, v | Cargo.toml | Update crate(s) |
| `<leader>cU` | n, v | Cargo.toml | Upgrade crate(s) to the latest version |
| `<leader>cA` | n | Cargo.toml | Upgrade all crates |
| `<leader>ct` / `<leader>cr` | n | Cargo.toml | Toggle version display / reload crate info |
| `<leader>cR` / `<leader>cD` / `<leader>cC` | n | Cargo.toml | Open repository / docs.rs / crates.io |

## Credits

Based on the [NvChad starter](https://github.com/NvChad/starter).
