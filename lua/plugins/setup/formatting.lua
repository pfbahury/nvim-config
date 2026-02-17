require("conform").setup({
  formatters_by_ft = {
    javascript = { "prettier", "prettierd", stop_after_first = true },
    typescript = { "prettier", "prettierd", stop_after_first = true },
  },
})
