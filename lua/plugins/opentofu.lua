return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        terraformls = {
          init_options = {
            terraform = { path = "tofu" },
          },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        terraform_fmt = {
          command = "tofu",
          args = { "fmt", "-" },
        },
      },
    },
  },
}
