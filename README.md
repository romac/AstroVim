# Neovim configuration

My personal [AstroNvim](https://github.com/AstroNvim/AstroNvim) v6 configuration uses [lazy.nvim](https://github.com/folke/lazy.nvim). It supports polyglot development with language-aware navigation, formatting, diagnostics, and focused editing tools.

## Highlights

- Language packs for Lua, Nix, Rust, Scala, Swift, and TypeScript.
- Custom support for Effed, Quint, Rhai, TLA+, and WebIDL.
- LSP code lenses, inlay hints, semantic tokens, format-on-save, Rust Analyzer settings, and Metals commands.
- Treesitter highlighting and navigation, Blink completion with LuaSnip, Copilot suggestions, and Mason-managed tools.
- Catppuccin Mocha and Rosé Pine Dawn themes that follow the system appearance.
- Neovide and WezTerm integration.
- Tools for search and replace, alignment, TODO comments, ANSI logs, Zen mode, GitHub navigation, and local AI workflows.

## Layout

- `init.lua` bootstraps lazy.nvim and loads the configuration.
- `lua/lazy_setup.lua` configures AstroNvim and plugin loading.
- `lua/community.lua` selects AstroCommunity modules.
- `lua/plugins/core.lua` configures editor options, diagnostics, file types, and core mappings.
- `lua/plugins/lsp.lua` configures language servers and formatting.
- `lua/plugins/ui.lua` configures themes and UI details.
- `lua/plugins/completion.lua`, `editing.lua`, and `integrations.lua` contain focused plugin groups.
- `lua/plugins/languages.lua`, `metals.lua`, and `treesitter.lua` contain language tools.
- `lua/quint.lua` registers the local Quint Treesitter grammar.
- `lua/editor.lua` configures editor commands and terminal integration.
- `lua/neovide.lua` contains Neovide-specific appearance and macOS keybindings.

The leader key is <kbd>Space</kbd> and the local leader is <kbd>,</kbd>. Use `:Lazy` to inspect or update plugins, `:Mason` to manage external tools, and AstroNvim's built-in which-key menus to discover mappings.

This configuration expects these local checkouts:

- Effed Neovim plugin: `~/Code/effed/editors/neovim`
- Clod Neovim plugin: `~/Code/clod-nvim`
- Quint Treesitter grammar: `~/Code/vendors/tree-sitter-quint`

## Installation

### Back up the current Neovim files

```shell
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
mv ~/.local/state/nvim ~/.local/state/nvim.bak
mv ~/.cache/nvim ~/.cache/nvim.bak
```

### Clone the repository

```shell
git clone git@github.com:romac/AstroVim.git ~/.config/nvim
```

### Start Neovim

```shell
nvim
```

lazy.nvim will install the configured plugins on first launch.
