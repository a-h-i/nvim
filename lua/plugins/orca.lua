return {
  {
    "PannenetsF/orca-ctl.nvim",
    cmd = {
      "Orca",
      "OrcaFind",
      "OrcaSwitchProject",
      "OrcaSwitchWorktree",
      "OrcaSwitchAgent",
      "OrcaSend",
      "OrcaPrompt",
      "OrcaOutput",
      "OrcaScreen",
      "OrcaWait",
      "OrcaAgentNew",
    },
    keys = {
      { "<leader>oo", "<cmd>Orca<cr>", desc = "Explorer" },
      { "<leader>of", "<cmd>OrcaFind<cr>", desc = "Find worktree or agent" },
      { "<leader>op", "<cmd>OrcaSwitchProject<cr>", desc = "Switch project" },
      { "<leader>ow", "<cmd>OrcaSwitchWorktree<cr>", desc = "Switch worktree" },
      { "<leader>oa", "<cmd>OrcaSwitchAgent<cr>", desc = "Switch agent" },
      { "<leader>on", "<cmd>OrcaAgentNew<cr>", desc = "New agent" },
      { "<leader>or", "<cmd>OrcaScreen<cr>", desc = "Follow agent screen" },
      { "<leader>oW", "<cmd>OrcaWait<cr>", desc = "Notify when idle" },
      { "<leader>os", ":OrcaSend<cr>", mode = "v", desc = "Send selection" },
    },
    -- /usr/bin/orca is the GNOME screen reader
    opts = { agent = "claude", bin = "orca-ide" },
  },
  {
    "folke/which-key.nvim",
    opts = { spec = { { "<leader>o", group = "orca" } } },
  },
}
