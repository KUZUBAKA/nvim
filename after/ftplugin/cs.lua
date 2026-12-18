local dir = vim.fs.dirname(vim.api.nvim_buf_get_name(0))
vim.b.unity_project = dir and require("lang-settings.project").is_unity(dir) or false

if vim.fn.executable("dotnet") == 0 then
 vim.notify_once("C# 補完には .NET SDK 10 が必要です。導入後に Neovim を再起動してください", vim.log.levels.WARN)
end

-- 初回インストール中でも C# の補完は利用できるようにする
if vim.treesitter.language.add("c_sharp") then
 vim.treesitter.start(0, "c_sharp")
end
