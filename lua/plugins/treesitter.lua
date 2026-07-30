---@type LazySpec
return {
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      treesitter = {
        ensure_installed = {
          "dockerfile",
          "fish",
          "gleam",
          "java",
          "just",
          "lua",
          "regex",
          "sql",
          "vim",
          "wit",
        },
      },
    },
  },
  {
    "aaronik/treewalker.nvim",
    cmd = "Treewalker",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {
      highlight_group = "DiffAdd",
    },
  },
}
