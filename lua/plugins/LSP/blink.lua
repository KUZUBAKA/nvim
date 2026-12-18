local M = require("blink-settings.manager")

vim.g.path_src = "cwd"

return
 {
  {
   "saghen/blink.cmp",
   version = "1.*",
   dependencies = {
    "mikavilpas/blink-ripgrep.nvim",
    version = "*", -- use the latest stable version
   },
   build = "cargo build --release",
   -- Roslyn が初期化される前に補完機能を登録する
   ft = "cs",
   event = { "InsertEnter", "CmdlineEnter" },
   opts = {
   },
   config = function()
    require("blink.cmp").setup({
     keymap = M.keymaps,
     completion = M.completion,
     sources = M.sources,
     cmdline = M.cmdline,
     enabled = function() return not M.in_comment_hide() end,
    })
    vim.api.nvim_create_autocmd({ "CursorMovedI", "TextChanged", "TextChangedI", "ModeChanged" }, {
     callback = function()
      if M.in_comment_hide() then require("blink.cmp").hide() end
     end,
    })
   end,
  },
  {
   "folke/lazydev.nvim",
   dependencies = {
    "DrKJeff16/wezterm-types",
   },
   ft = "lua",
   opts = {
    library = {
     "lazy.nvim",
     vim.fn.stdpath("config") .. "/lua/types",
     { path = "wezterm-types", mods = { "wezterm" } },
    },
   },
  },
 }
