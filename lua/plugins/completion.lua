local codestral_key
local codestral_key_loaded = false

local function get_codestral_key()
  if codestral_key_loaded then return codestral_key end
  -- Cache failures too, so cancelled authorization does not prompt on every keystroke.
  codestral_key_loaded = true
  local ok, result = pcall(
    function()
      return vim
        .system({ "/opt/homebrew/bin/op", "read", "--no-newline", "op://API Keys/Codestral/api-key" }, {
          text = true,
          timeout = 60000,
        })
        :wait()
    end
  )
  if ok and result.code == 0 and result.stdout and result.stdout ~= "" then
    codestral_key = result.stdout
  else
    -- Do not include command output, which could contain credential data.
    vim.notify(
      "Cannot read the Codestral key from 1Password. Check CLI access, then restart Neovim.",
      vim.log.levels.ERROR
    )
  end
  return codestral_key
end

---@type LazySpec
return {
  {
    "L3MON4D3/LuaSnip",
    specs = { { "saghen/blink.cmp", opts = { snippets = { preset = "luasnip" } } } },
  },
  {
    "saghen/blink.cmp",
    dependencies = { "milanglacier/minuet-ai.nvim" },
    opts = function(_, opts)
      opts.completion.list.selection = { preselect = true, auto_insert = true }

      -- Accept inline suggestions first, then use Blink's usual key behavior.
      local function minuet_action(action)
        return function()
          local virtualtext = require("minuet.virtualtext").action
          if virtualtext.is_visible() then
            virtualtext[action]()
            return true
          end
        end
      end
      table.insert(opts.keymap["<Tab>"], 1, minuet_action "accept")
      table.insert(opts.keymap["<C-J>"], 1, minuet_action "accept_line")
      table.insert(opts.keymap["<C-e>"], 1, minuet_action "dismiss")
    end,
  },
  {
    "milanglacier/minuet-ai.nvim",
    main = "minuet",
    keys = {
      { "<Leader>md", "<Cmd>Minuet virtualtext disable<CR>", desc = "Disable AI suggestions" },
      { "<Leader>me", "<Cmd>Minuet virtualtext enable<CR>", desc = "Enable AI suggestions" },
      { "<Leader>mt", "<Cmd>Minuet virtualtext toggle<CR>", desc = "Toggle AI suggestions" },
    },
    opts = {
      provider = "codestral",
      n_completions = 1,
      provider_options = {
        codestral = {
          model = "codestral-latest",
          api_key = get_codestral_key,
          optional = { max_tokens = 256 },
        },
      },
      virtualtext = {
        auto_trigger_ft = { "*" },
        auto_trigger_ignore_ft = { "help" },
        keymap = {
          next = "<C-X>",
          prev = "<C-Z>",
          accept_line = "<C-Down>",
        },
      },
      enable_predicates = {
        -- Preserve the existing exclusion for shell environment files.
        function() return vim.bo.filetype ~= "sh" or not vim.fs.basename(vim.api.nvim_buf_get_name(0)):match "^%.env.*" end,
        -- Minuet requires a key before it can construct the authorization header.
        function() return get_codestral_key() ~= nil end,
      },
    },
  },
}
