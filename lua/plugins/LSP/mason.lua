return {
 {
  "mason-org/mason-lspconfig.nvim",
  dependencies = {
   "mason-org/mason.nvim",
   "neovim/nvim-lspconfig",
  },
  config = function()
   local has_dotnet = vim.fn.executable("dotnet") == 1
   require("mason-lspconfig").setup({
    -- Mason に他の C# サーバーが残っていても Roslyn だけを起動する
    automatic_enable = {
     exclude = has_dotnet and { "omnisharp", "csharp_ls" } or { "roslyn_ls" },
    },
    ensure_installed = {
     "lua_ls",
     "jsonls",
     "yamlls",
     "clangd",
     "pyright",
     "intelephense",
     "lemminx",
     "rust_analyzer",
     "taplo",
     "html",
     "emmet_language_server",
     "cssls",
     "ruby_lsp",
     "sqlls",
     "bashls",
     "fish_lsp",
     has_dotnet and "roslyn_ls" or nil,
    },
   })

   local bedrock = require("lang-settings.project").is_bedrock(vim.fn.getcwd())
   require("lang-settings.lua_ls")()
   require("lang-settings.yamlls")()
   require("lang-settings.jsonls")(bedrock)
   require("lang-settings.rust_analyzer")()
   require("lang-settings.emment_language_server")()
   require("lang-settings.ts_ls")(bedrock)
   require("lang-settings.gdscript")()
   require("lang-settings.bedrock")()

   vim.lsp.enable("lua_ls")
   vim.lsp.enable("jsonls")
   vim.lsp.enable("yamlls")
   vim.lsp.enable("clangd")
   vim.lsp.enable("pyright")
   vim.lsp.enable("intelephense")
   vim.lsp.enable("lemminx")
   vim.lsp.enable("rust_analyzer")
   vim.lsp.enable("taplo")
   vim.lsp.enable("html")
   vim.lsp.enable("cssls")
   vim.lsp.enable("emmet_language_server")
   vim.lsp.enable("ts_ls")
   vim.lsp.enable("ruby_lsp")
   vim.lsp.enable("gdscript")
   vim.lsp.enable("bedrock")
   vim.lsp.enable("sqlls")
   vim.lsp.enable("bashls")
   vim.lsp.enable("fish_lsp")
  end,
 },
 {
  "WhoIsSethDaniel/mason-tool-installer.nvim",
  dependencies = {
   "mason-org/mason.nvim",
  },
  opts = {
   ensure_installed = {
    "stylua",
    "biome",
    "black",
    "flake8",
    "eslint_d",
    "prettier",
    "prettierd",
   },
  },
 },
 {
  "mason-org/mason.nvim",
  opts = {},
 },
 {
  "b0o/SchemaStore.nvim",
 },
 {
  "neovim/nvim-lspconfig",
 },
}
