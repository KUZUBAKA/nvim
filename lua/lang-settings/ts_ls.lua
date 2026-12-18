local dir = vim.fn.stdpath("data") .. "/bedrock-scripts"
local cmd = {
 "npm",
 "install",
 "--prefix",
 dir,
 "--no-package-lock",
 "--no-audit",
 "--no-fund",
 "typescript@6",
 "typescript-language-server",
}

if not vim.uv.fs_stat(dir .. "/node_modules/.bin/typescript-language-server") then
 vim.fn.system(cmd)
end

local api = {
 "npm",
 "install",
 "--prefix",
 dir,
 "--no-package-lock",
 "--no-audit",
 "--no-fund",
 "@minecraft/server@beta",
 "@minecraft/server-ui@beta",
 "@minecraft/debug-utilities@beta",
 "@minecraft/server-gametest@beta",
}

if not vim.uv.fs_stat(dir .. "/node_modules/@minecraft") then
 vim.fn.system(api)
end

return function(bedrock)
 local path = vim.fs.joinpath(vim.fn.getcwd(), "jsconfig.json")
 if bedrock and not vim.uv.fs_stat(path) then
  local paths = { ["@minecraft/*"] = { dir .. "/node_modules/@minecraft/*" } }
  vim.fn.writefile({ vim.json.encode({ compilerOptions = { paths = paths } }) }, path)
 end

 vim.lsp.config("ts_ls", {
  cmd = { dir .. "/node_modules/.bin/typescript-language-server", "--stdio" },
 })
end
