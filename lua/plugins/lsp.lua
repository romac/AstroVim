local function cwd_root(_, on_dir) on_dir(vim.fn.getcwd()) end

---@type LazySpec
return {
  "AstroNvim/astrolsp",
  ---@type AstroLSPOpts
  opts = {
    features = {
      inlay_hints = true,
    },
    formatting = {
      format_on_save = {
        enabled = true,
        ignore_filetypes = {
          "crates.nvim",
          "fish",
          "markdown",
          "toml",
        },
      },
      disabled = { "fish_lsp" },
      timeout_ms = 1000,
    },
    servers = {
      "fish_lsp",
      "gleam",
      "hls",
      "quint",
      "rhai",
      "ty",
    },
    ---@diagnostic disable: missing-fields
    config = {
      quint = {
        cmd = { "quint-language-server", "--stdio" },
        filetypes = { "quint" },
        root_dir = cwd_root,
      },
      rhai = {
        cmd = { "rhai", "lsp", "stdio" },
        filetypes = { "rhai" },
        root_dir = cwd_root,
      },
      ty = {
        cmd = { "ty", "server" },
        filetypes = { "python" },
        root_dir = cwd_root,
      },
      rust_analyzer = {
        settings = {
          ["rust-analyzer"] = {
            cargo = {
              autoreload = true,
              extraEnv = { CARGO_PROFILE_RUST_ANALYZER_INHERITS = "dev" },
              extraArgs = { "--profile", "rust-analyzer" },
              features = "all",
              buildScripts = { enable = true },
            },
            check = {
              command = "clippy",
              allTargets = true,
            },
            completion = { postfix = { enable = true } },
            procMacro = { enable = true },
            imports = { granularity = { group = "module" } },
            diagnostics = { disabled = { "unresolved-proc-macro" } },
            inlayHints = {
              typeHints = { enable = false },
              parameterHints = { enable = true },
              chainingHints = { enable = true },
              closureReturnTypeHints = { enable = "with_block" },
              implicitDrops = { enable = false },
            },
          },
        },
      },
    },
  },
}
