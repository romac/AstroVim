local virtual_text = {
  severity = { max = vim.diagnostic.severity.WARN },
}

local virtual_lines = {
  severity = { min = vim.diagnostic.severity.ERROR },
}

local function toggle_virtual_lines()
  local current = vim.diagnostic.config().virtual_lines
  local enabled = current ~= nil and current ~= false

  vim.diagnostic.config {
    virtual_text = virtual_text,
    virtual_lines = not enabled and virtual_lines or false,
  }
end

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    features = {
      large_buf = { size = 1024 * 256, lines = 10000 },
      diagnostics = { virtual_text = true, virtual_lines = false },
    },
    diagnostics = {
      virtual_text = virtual_text,
      virtual_lines = virtual_lines,
    },
    filetypes = {
      extension = {
        ktn = "kitten",
        pbxproj = "json",
        qnt = "quint",
        udl = "webidl",
        xcproj = "json",
      },
    },
    options = {
      opt = {
        number = true,
        relativenumber = false,
        signcolumn = "yes",
        wrap = false,
      },
    },
    autocmds = {
      markdown_wrap = {
        {
          event = "FileType",
          pattern = "markdown",
          callback = function() vim.opt_local.wrap = true end,
        },
      },
    },
    mappings = {
      n = {
        ["<Leader>m"] = { desc = "Minuet", icon = "♫" },
        ["]b"] = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
        ["[b"] = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },
        ["<Leader>bd"] = {
          function()
            require("astroui.status.heirline").buffer_picker(
              function(bufnr) require("astrocore.buffer").close(bufnr) end
            )
          end,
          desc = "Close buffer from tabline",
        },
        ["<Leader>uq"] = {
          function() vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1) end,
          desc = "Clear multicursors",
        },
        ["<Leader>uV"] = { toggle_virtual_lines, desc = "Toggle virtual lines" },
      },
    },
  },
}
