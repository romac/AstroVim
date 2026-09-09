---@type LazySpec
return {
  {
    "AstroNvim/astroui",
    ---@type AstroUIOpts
    opts = {
      colorscheme = "catppuccin-mocha",
      highlights = {
        init = {
          LspInlayHint = { fg = "#606060", bg = "NONE" },
          MinuetVirtualText = { fg = "#777A9E", bg = "NONE", italic = false },
        },
        ["rose-pine"] = {
          MinuetVirtualText = { fg = "#686B8C", bg = "NONE", italic = false },
        },
      },
      icons = {
        LSPLoading1 = "⠋",
        LSPLoading2 = "⠙",
        LSPLoading3 = "⠹",
        LSPLoading4 = "⠸",
        LSPLoading5 = "⠼",
        LSPLoading6 = "⠴",
        LSPLoading7 = "⠦",
        LSPLoading8 = "⠧",
        LSPLoading9 = "⠇",
        LSPLoading10 = "⠏",
      },
    },
  },
  {
    "catppuccin",
    opts = {
      no_italic = true,
      color_overrides = {
        mocha = { base = "#1a1b26" },
      },
    },
  },
  {
    "rose-pine/neovim",
    opts = {
      styles = { italic = false },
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
}
