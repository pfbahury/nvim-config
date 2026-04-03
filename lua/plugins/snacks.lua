return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            hidden = true, -- show hidden files (dotfiles)
            ignored = true, -- show git-ignored files
          },
          files = {
            hidden = true, -- for file picker (<leader><space>)
            ignored = true,
          },
          grep = {
            hidden = true, -- for grep search
            ignored = true,
          },
        },
      },
    },
  },
}
