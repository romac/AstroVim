for _, alias in ipairs {
  { "W", "w" },
  { "Q", "q" },
} do
  vim.api.nvim_create_user_command(alias[1], alias[2], { nargs = 0 })
end

if vim.env.TERM_PROGRAM == "WezTerm" then
  local function set_tab_title(title) vim.system({ "wezterm", "cli", "set-tab-title", title }, { detach = true }) end

  local group = vim.api.nvim_create_augroup("wezterm_tab_title", { clear = true })
  vim.api.nvim_create_autocmd("BufEnter", {
    group = group,
    callback = function(event)
      local title = event.file == "" and "nvim" or string.format("nvim: %s", vim.fs.basename(event.file))
      set_tab_title(title)
    end,
  })
  vim.api.nvim_create_autocmd("VimLeave", {
    group = group,
    callback = function() set_tab_title "" end,
  })
end

require "neovide"
