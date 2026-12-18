return {
 default = function()
  local no_buffer_filetypes = {
   "yaml",
   "json",
   "plaintext",
   "markdown",
  }

  local current_filetype = vim.bo.filetype

  if vim.tbl_contains(no_buffer_filetypes, current_filetype) then
   if current_filetype == "markdown" or current_filetype == "plaintext" then
    return { "snippets" }
   end
  end

  return { "lazydev", "lsp", "path", "snippets", "ripgrep" }
 end,
 per_filetype = {
  cs = { "lsp", "path", "snippets" },
 },
 providers = {
  snippets = {
   opts = {
    extended_filetypes = { unity_cs = { "cs" } },
    get_filetype = function(ctx)
     local ft = vim.bo[ctx.bufnr].filetype
     if ft == "cs" and vim.b[ctx.bufnr].unity_project then return "unity_cs" end
     return ft
    end,
   },
  },
  buffer = {
   transform_items = function(_, items)
    return vim.tbl_filter(function(it) return it.label:match("[\128-\255]") == nil end, items)
   end,
  },
  lazydev = {
   name = "LazyDev",
   module = "lazydev.integrations.blink",
   score_offset = 100,
  },
  crates = {
   name = "crates",
   module = "blink.compat.source",
  },
  path = {
   opts = {
    get_cwd = function(context)
     if vim.g.path_src == "file" then
      local file_path = vim.api.nvim_buf_get_name(context.bufnr)
      local file_dir = vim.fs.dirname(file_path)
      return file_dir
     end
     return vim.fn.getcwd()
    end
   }
  },
  ripgrep = {
   module = "blink-ripgrep",
   name = "Ripgrep",
   -- see the full configuration below for all available options
   ---@module "blink-ripgrep"
   ---@type blink-ripgrep.Options
   opts = {},
  },
 },
}
