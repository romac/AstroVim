---@type LazySpec
return {
  {
    "Julian/lean.nvim",
    event = { "BufReadPre *.lean", "BufNewFile *.lean" },
    init = function()
      -- Enable Lean's buffer-local proof and infoview mappings.
      vim.g.lean_config = { mappings = true }
    end,
  },

  {
    dir = "~/Code/effed/editors/neovim",
    name = "effed.nvim",
    lazy = false,
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    init = function() vim.g.effed_auto_setup = false end,
    config = function() require("effed").setup() end,
  },

  {
    "flix/nvim",
    name = "flix.nvim",
    ft = "flix",
    config = function()
      require("flix").setup {
        jar = "/opt/homebrew/opt/flix/libexec/flix.jar",
        root_markers = { "flix.toml", ".git" },
      }
      vim.lsp.enable "flix"
    end,
  },

  {
    "rhaiscript/vim-rhai",
    ft = "rhai",
  },

  {
    "florentc/vim-tla",
    ft = "tla",
  },
}
