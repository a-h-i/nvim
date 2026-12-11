return {
  "coder/claudecode.nvim",
  opts = {
    terminal = {
      snacks_win_opts = {
        keys = {
          -- Claude Code reads Ctrl+J as a newline
          claude_new_line = {
            "<S-CR>",
            function(self)
              vim.api.nvim_chan_send(vim.bo[self.buf].channel, "\n")
            end,
            mode = "t",
            desc = "Newline",
          },
          nav_h = { "<C-h>", "<cmd>TmuxNavigateLeft<cr>", mode = "t", desc = "Window left" },
          nav_j = { "<C-j>", "<cmd>TmuxNavigateDown<cr>", mode = "t", desc = "Window down" },
          nav_k = { "<C-k>", "<cmd>TmuxNavigateUp<cr>", mode = "t", desc = "Window up" },
          nav_l = { "<C-l>", "<cmd>TmuxNavigateRight<cr>", mode = "t", desc = "Window right" },
        },
      },
    },
  },
}
