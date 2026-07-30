local M = {}

local grammar_path = vim.fn.expand "~/Code/vendors/tree-sitter-quint"

local function register_treesitter()
  local ok, parsers = pcall(require, "nvim-treesitter.parsers")
  if not ok then return end

  parsers.quint = {
    install_info = {
      path = grammar_path,
      -- The vendor repository owns both Neovim and Helix queries.
      queries = "queries",
    },
  }
end

function M.setup()
  register_treesitter()

  local group = vim.api.nvim_create_augroup("quint_treesitter", { clear = true })
  vim.api.nvim_create_autocmd("User", {
    group = group,
    pattern = "TSUpdate",
    callback = register_treesitter,
  })
end

return M
