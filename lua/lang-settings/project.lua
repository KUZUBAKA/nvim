local M = {}

function M.is_unity(dir)
 return vim.fs.find("ProjectSettings/ProjectVersion.txt", {
  path = dir,
  upward = true,
  type = "file",
 })[1] ~= nil
end

-- Unity の Packages/manifest.json と Bedrock のパックを区別する
function M.is_bedrock(dir)
 if M.is_unity(dir) then return false end

 local skip = { [".git"] = true, node_modules = true, Library = true, target = true }
 for name, kind in vim.fs.dir(dir, {
  depth = math.huge,
  skip = function(path) return not skip[vim.fs.basename(path)] end,
 }) do
  if kind == "file" and vim.fs.basename(name) == "manifest.json" then
   local ok, lines = pcall(vim.fn.readfile, vim.fs.joinpath(dir, name))
   if ok then
    local manifest = table.concat(lines, "\n")
    if manifest:find('"header"%s*:%s*{') and manifest:find('"modules"%s*:%s*%[') then return true end
   end
  end
 end
 return false
end

return M
