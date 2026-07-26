-- You can also add or configure plugins by creating files in this `plugins/` folder
-- PLEASE REMOVE THE EXAMPLES YOU HAVE NO INTEREST IN BEFORE ENABLING THIS FILE
-- Here are some examples:

---@type LazySpec
return {

  { "goolord/alpha-nvim", enabled = false },
  { "nvim-telescope/telescope.nvim", enabled = false },

  -- open directly into a new buffer instead of the dashboard
  {
    "folke/snacks.nvim",
    opts = function(_, opts) opts.dashboard.enabled = false end,
  },

  {
    "chrisgrieser/nvim-rip-substitute",
    keys = {
      {
        "<leader>fs",
        function() require("rip-substitute").sub() end,
        mode = { "n", "x" },
        desc = "Search & replace in buffer",
      },
    },
  },

  {
    "romac/openingh.nvim",
    cmd = { "OpenInGHRepo", "OpenInGHFile", "OpenInGHFileLines" },
    keys = {
      {
        "<leader>go",
        desc = " Open in GitHub",
      },
      {
        "<leader>gor",
        function() vim.cmd "OpenInGHRepo" end,
        mode = { "n", "x" },
        desc = "Open GitHub repo",
      },
      {
        "<leader>gof",
        function() vim.cmd "OpenInGHFile" end,
        mode = { "n", "x" },
        desc = "Open file in GitHub",
      },
      {
        "<leader>gol",
        function() vim.cmd "OpenInGHFileLines" end,
        mode = { "n", "x", "v" },
        desc = "Open file in GitHub (lines)",
      },
    },
  },

  {
    "cormacrelf/dark-notify",
    event = "ColorScheme",
    config = function()
      require("dark_notify").run {
        schemes = {
          dark = "catppuccin-mocha",
          light = "rose-pine-dawn",
        },
      }
    end,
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
    event = { "ModeChanged", "CmdlineChanged" }, -- for lazy loading
    config = function() require "instant_rename" end,
  },

  {
    "m00qek/baleia.nvim",
    config = function()
      vim.g.baleia = require("baleia").setup {}

      -- Command to colorize the current buffer
      vim.api.nvim_create_user_command(
        "BaleiaColorize",
        function() vim.g.baleia.once(vim.api.nvim_get_current_buf()) end,
        { bang = true }
      )

      -- Command to show logs
      vim.api.nvim_create_user_command("BaleiaLogs", vim.g.baleia.logger.show, { bang = true })
    end,
    keys = {
      {
        "<leader>u%",
        function() vim.g.baleia.once(vim.api.nvim_get_current_buf()) end,
        mode = { "n", "x" },
        desc = "Colorize current buffer",
      },
    },
  },

  -- Claude On Demand
  {
    dir = "~/Code/clod-nvim",
    dependencies = { "romac/claude-agent-sdk-lua" },
    cmd = { "Clod", "ClodCancel" },
    keys = {
      { "<leader>ai", mode = { "n", "v" }, desc = "Clod: Summon" },
    },
    opts = {},
  },

  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {
      enabled = false,
      completions = {
        lsp = { enabled = true },
        blink = { enabled = true },
      },
    },
  },

  -- You can disable default plugins as follows:
  -- { "max397574/better-escape.nvim", enabled = false },

  -- You can also easily customize additional setup of plugins that is outside of the plugin's setup call
  -- {
  --   "L3MON4D3/LuaSnip",
  --   config = function(plugin, opts)
  --     require "astronvim.plugins.configs.luasnip"(plugin, opts) -- include the default astronvim config that calls the setup call
  --     -- add more custom luasnip configuration such as filetype extend or custom snippets
  --     local luasnip = require "luasnip"
  --     luasnip.filetype_extend("javascript", { "javascriptreact" })
  --   end,
  -- },

  -- {
  --   "windwp/nvim-autopairs",
  --   config = function(plugin, opts)
  --     require "astronvim.plugins.configs.nvim-autopairs"(plugin, opts) -- include the default astronvim config that calls the setup call
  --     -- add more custom autopairs configuration such as custom rules
  --     local npairs = require "nvim-autopairs"
  --     local Rule = require "nvim-autopairs.rule"
  --     local cond = require "nvim-autopairs.conds"
  --     npairs.add_rules(
  --       {
  --         Rule("$", "$", { "tex", "latex" })
  --           -- don't add a pair if the next character is %
  --           :with_pair(cond.not_after_regex "%%")
  --           -- don't add a pair if  the previous character is xxx
  --           :with_pair(
  --             cond.not_before_regex("xxx", 3)
  --           )
  --           -- don't move right when repeat character
  --           :with_move(cond.none())
  --           -- don't delete if the next character is xx
  --           :with_del(cond.not_after_regex "xx")
  --           -- disable adding a newline when you press <cr>
  --           :with_cr(cond.none()),
  --       },
  --       -- disable for .vim files, but it work for another filetypes
  --       Rule("a", "a", "-vim")
  --     )
  --   end,
  -- },
}
