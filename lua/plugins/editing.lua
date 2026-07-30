---@type LazySpec
return {
  {
    "folke/snacks.nvim",
    opts = function(_, opts) opts.dashboard.enabled = false end,
  },
  {
    "chrisgrieser/nvim-rip-substitute",
    keys = {
      {
        "<Leader>fs",
        function() require("rip-substitute").sub() end,
        mode = { "n", "x" },
        desc = "Search and replace in buffer",
      },
    },
  },
  {
    "folke/todo-comments.nvim",
    opts = {
      highlight = {
        pattern = { ".*<(KEYWORDS)?\\s*[:-]", ".*<(KEYWORDS)\\(\\w*\\)\\s*[:-]" },
        keyword = "fg",
      },
      search = {
        pattern = "\\b(KEYWORDS)(\\(\\w*\\))?\\s*[:-]",
      },
    },
  },
  {
    "mei28/instant_rename.nvim",
    event = { "ModeChanged", "CmdlineChanged" },
    config = function() require "instant_rename" end,
  },
  {
    "m00qek/baleia.nvim",
    config = function()
      vim.g.baleia = require("baleia").setup {}
      vim.api.nvim_create_user_command(
        "BaleiaColorize",
        function() vim.g.baleia.once(vim.api.nvim_get_current_buf()) end,
        { bang = true }
      )
      vim.api.nvim_create_user_command("BaleiaLogs", vim.g.baleia.logger.show, { bang = true })
    end,
    keys = {
      {
        "<Leader>u%",
        function() vim.g.baleia.once(vim.api.nvim_get_current_buf()) end,
        mode = { "n", "x" },
        desc = "Colorize current buffer",
      },
    },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    cmd = "RenderMarkdown",
    ft = "markdown",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {
      enabled = false,
      completions = {
        lsp = { enabled = true },
        blink = { enabled = true },
      },
    },
  },
  {
    "junegunn/vim-easy-align",
    keys = {
      { "ga", "<Plug>(EasyAlign)", mode = "x" },
      { "ga", "<Plug>(EasyAlign)", mode = "n" },
    },
  },
}
