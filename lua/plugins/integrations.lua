---@type LazySpec
return {
  {
    "romac/openingh.nvim",
    cmd = { "OpenInGHRepo", "OpenInGHFile", "OpenInGHFileLines" },
    keys = {
      { "<Leader>go", desc = " Open in GitHub" },
      {
        "<Leader>gor",
        function() vim.cmd "OpenInGHRepo" end,
        mode = { "n", "x" },
        desc = "Open GitHub repository",
      },
      {
        "<Leader>gof",
        function() vim.cmd "OpenInGHFile" end,
        mode = { "n", "x" },
        desc = "Open GitHub file",
      },
      {
        "<Leader>gol",
        function() vim.cmd "OpenInGHFileLines" end,
        mode = { "n", "x", "v" },
        desc = "Open GitHub file lines",
      },
    },
  },
  {
    dir = "~/Code/clod-nvim",
    dependencies = { "romac/claude-agent-sdk-lua" },
    cmd = { "Clod", "ClodCancel" },
    keys = {
      { "<Leader>ai", mode = { "n", "v" }, desc = "Clod: Summon" },
    },
    opts = {},
  },
}
