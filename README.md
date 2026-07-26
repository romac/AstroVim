# Neovim configuration

My personal [AstroNvim](https://github.com/AstroNvim/AstroNvim) v6 configuration, managed with [lazy.nvim](https://github.com/folke/lazy.nvim). It is tuned for polyglot development, with an emphasis on language-aware navigation, formatting, diagnostics, and a small set of focused editing workflows.

## Highlights

- Language packs for Lua, Nix, Rust, Scala, Swift, and TypeScript, plus custom support for Effed, Quint, Rhai, TLA+, WebIDL, and other formats.
- LSP features including code lenses, inlay hints, semantic tokens, format-on-save, tailored Rust Analyzer settings, and an extended set of Metals commands.
- Treesitter-based highlighting and navigation, Blink completion with LuaSnip, Copilot suggestions, and Mason-managed development tools.
- Catppuccin Mocha and Rosé Pine Dawn themes selected to match the system appearance, with dedicated Neovide and WezTerm integration.
- Focused editing tools for search and replace, alignment, TODO comments, ANSI-colored logs, Zen mode, GitHub navigation, and local AI-assisted workflows.

## Layout

- `init.lua` bootstraps lazy.nvim and loads the configuration.
- `lua/lazy_setup.lua` configures AstroNvim and plugin loading.
- `lua/community.lua` selects AstroCommunity modules and language packs.
- `lua/plugins/` contains plugin, LSP, formatter, Treesitter, UI, and keymap customizations.
- `lua/polish.lua` holds filetype detection, custom parser registration, terminal integration, and final editor tweaks.
- `lua/neovide.lua` contains Neovide-specific appearance and macOS keybindings.

The leader key is <kbd>Space</kbd> and the local leader is <kbd>,</kbd>. Use `:Lazy` to inspect or update plugins, `:Mason` to manage external tools, and AstroNvim's built-in which-key menus to discover mappings.

This is a personal configuration rather than a portable distribution. Some integrations expect local checkouts under `~/Code`, notably the Effed and Clod Neovim plugins and the Quint Treesitter grammar.

## Installation

#### Make a backup of your current nvim and shared folder

```shell
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
mv ~/.local/state/nvim ~/.local/state/nvim.bak
mv ~/.cache/nvim ~/.cache/nvim.bak
```

#### Clone the repository

```shell
git clone git@github.com:romac/AstroVim.git ~/.config/nvim
```

#### Start Neovim

```shell
nvim
```

lazy.nvim will install the configured plugins on first launch.
