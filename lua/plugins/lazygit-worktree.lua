return {
  {
    "folke/snacks.nvim",
    keys = {
      {
        "<leader>gg",
        function()
          local new_dir_file = vim.fn.tempname()
          Snacks.lazygit({
            env = { LAZYGIT_NEW_DIR_FILE = new_dir_file },
            win = {
              on_close = function()
                if vim.fn.filereadable(new_dir_file) == 1 then
                  local new_dir = vim.fn.readfile(new_dir_file)[1]
                  vim.fn.delete(new_dir_file)
                  if new_dir and new_dir ~= "" and vim.fn.isdirectory(new_dir) == 1 then
                    vim.cmd.cd(new_dir)
                    vim.notify("Switched directory to: " .. new_dir)
                  end
                end
              end,
            },
          })
        end,
        desc = "Lazygit (Sync Worktree)",
      },
    },
  },
}
