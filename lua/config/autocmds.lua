-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
--
--
-- 
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    local dir = vim.fn.stdpath("config")
    vim.system({ "git", "-C", dir, "pull", "--ff-only", "--quiet" }, {}, function(res)
      vim.schedule(function()
        if res.code ~= 0 then
          vim.notify("nvim config pull failed:\n" .. (res.stderr or ""), vim.log.levels.WARN)
        end
      end)
    end)
  end,
})
