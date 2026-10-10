return {
  "folke/noice.nvim",
  opts_extend = { "routes" },
  opts = {
    lsp = {
      signature = {
        enabled = false,
      },
    },
    routes = {
      {
        filter = {
          event = "lsp",
          kind = "progress",
          any = {
            { find = "pyright" },
            { find = "basedpyright" },
          },
        },
        opts = { skip = true },
      },
    },
  },
}
