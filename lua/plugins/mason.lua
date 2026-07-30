---@type LazySpec
return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = {
      ensure_installed = {
        "rust-analyzer",
        "haskell-language-server",
        "fourmolu",
        "prettier",
        "clang-format",
        "tree-sitter-cli",
        "typos-lsp",
      },
    },
  },
}
