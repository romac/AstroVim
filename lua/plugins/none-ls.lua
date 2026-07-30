---@type LazySpec
return {
  "nvimtools/none-ls.nvim",
  opts = function(_, opts)
    local null_ls = require "null-ls"
    opts.sources = require("astrocore").list_insert_unique(opts.sources, {
      null_ls.builtins.formatting.alejandra,
      null_ls.builtins.formatting.swift_format,
      null_ls.builtins.formatting.prettier,
    })
  end,
}
