---@type LazySpec
return {
  {
    dir = "~/Code/effed/editors/neovim",
    name = "effed.nvim",
    lazy = false,
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    init = function() vim.g.effed_auto_setup = false end,
    config = function() require("effed").setup() end,
  },

  {
    "rhaiscript/vim-rhai",
    ft = "rhai",
  },

  {
    "florentc/vim-tla",
    ft = "tla",
  },

  {
    "padenot/webidl.nvim",
    ft = "udl",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
  },
}
