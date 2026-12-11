-- Runs golangci-lint from the nearest go.mod's folder, on the buffer's package.
return {
  "mfussenegger/nvim-lint",
  opts = function(_, opts)
    opts.linters = opts.linters or {}
    opts.linters.golangcilint = function()
      local linter = vim.deepcopy(require("lint.linters.golangcilint"))
      local root = vim.fs.root(0, "go.mod")
      if root then
        linter.cwd = root
        linter.args[#linter.args] = function()
          return vim.fn.expand("%:p:h")
        end
      end
      return linter
    end
  end,
}
