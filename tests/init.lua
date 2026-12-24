-- Plenary runs each spec file in its own Neovim process, in parallel.
-- Give every process a private cache dir so `Utils.cache.clear()` in one
-- spec can't delete files another spec just wrote.
vim.env.XDG_CACHE_HOME = vim.fn.tempname()

local root = vim.fn.fnamemodify(".", ":p")
local plenary_path = root .. "pack/vendor/start/plenary.nvim"
if vim.uv.fs_stat(plenary_path) then
  vim.opt.runtimepath:append(plenary_path)
end
