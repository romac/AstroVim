# Neovim configuration

My personal [AstroNvim](https://github.com/AstroNvim/AstroNvim) v6 configuration uses [lazy.nvim](https://github.com/folke/lazy.nvim). It supports polyglot development with language-aware navigation, formatting, diagnostics, and focused editing tools.

## Highlights

- Language packs for Lua, Nix, Rust, Scala, Swift, and TypeScript.
- Custom support for Effed, Quint, Rhai, TLA+, and WebIDL.
- LSP code lenses, inlay hints, semantic tokens, format-on-save, Rust Analyzer settings, and Metals commands.
- Treesitter highlighting and navigation, Blink completion with LuaSnip, Minuet/Codestral suggestions, and Mason-managed tools.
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

### AI completions

Enable **Settings → Developer → Integrate with 1Password CLI** in 1Password. Minuet reads `op://API Keys/Codestral/api-key` with `/opt/homebrew/bin/op read` when it first needs the key, then caches the value in memory for the Neovim session. This also works when Neovide starts from the Dock; `CODESTRAL_API_KEY` is not required. Minuet uses the Codestral endpoint at `https://codestral.mistral.ai/v1/fim/completions`.

The first read can wait up to 60 seconds for 1Password authorization. If it fails or you cancel authorization, restart Neovim after resolving access. Restart Neovim after rotating the key to refresh the cached value.

Minuet shows inline suggestions automatically. Press <kbd>Tab</kbd> to accept, <kbd>Ctrl-J</kbd> or <kbd>Ctrl-Down</kbd> to accept one line, and <kbd>Ctrl-E</kbd> to dismiss. <kbd>Ctrl-X</kbd> and <kbd>Ctrl-Z</kbd> request or cycle suggestions. Blink retains its normal key behavior when no inline suggestion is visible.
