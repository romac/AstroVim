---@type LazySpec
return {
  {
    "L3MON4D3/LuaSnip",
    specs = { { "saghen/blink.cmp", opts = { snippets = { preset = "luasnip" } } } },
  },
  {
    "saghen/blink.cmp",
    opts = {
      completion = {
        list = { selection = { preselect = true, auto_insert = true } },
      },
    },
  },
  {
    "zbirenbaum/copilot.lua",
    opts = {
      filetypes = {
        ["*"] = true,
        help = false,
        sh = function() return not vim.fs.basename(vim.api.nvim_buf_get_name(0)):match "^%.env.*" end,
      },
    },
  },
}
