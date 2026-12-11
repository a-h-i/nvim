return {
  -- 1. GitOps & Offline CRD Schema Matching (Flux, CNPG, K8s, Helm)
  {
    "cenk1cenk2/schema-companion.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = function()
      require("schema-companion").setup({
        log_level = vim.log.levels.INFO,
      })
    end,
  },

  -- Hook schema-companion into LazyVim's yamlls (and helm_ls if installed)
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        yamlls = {
          on_new_config = function(new_config)
            local sc = require("schema-companion")
            new_config.settings =
              vim.tbl_deep_extend("force", new_config.settings or {}, sc.setup_client(sc.adapters.yamlls.setup({
                sources = {
                  -- Matches K8s core + Flux, CNPG, etc. from Datree CRDs-catalog
                  sc.sources.matchers.kubernetes.setup({ version = "master" }),
                  -- Fallback to SchemaStore (kustomization.yaml, GitHub Actions, etc.)
                  sc.sources.lsp.setup(),
                  sc.sources.schemas.setup({}),
                },
              })).settings or {})
          end,
        },
        helm_ls = {
          on_new_config = function(new_config)
            local sc = require("schema-companion")
            new_config.settings =
              vim.tbl_deep_extend("force", new_config.settings or {}, sc.setup_client(sc.adapters.helmls.setup({
                sources = {
                  sc.sources.matchers.kubernetes.setup({ version = "master" }),
                },
              })).settings or {})
          end,
        },
      },
    },
  },

  -- 2. Live Cluster UI & Flux Reconcile inside Neovim
  {
    "ramilito/kubectl.nvim",
    dependencies = "saghen/blink.download", -- optional, if you use blink.cmp
    cmd = { "Kubectl", "Kubectx", "Kubens" },
    keys = {
      { "<leader>k", "<cmd>lua require('kubectl').toggle()<cr>", desc = "Toggle Kubectl UI" },
    },
    opts = {},
  },
}
