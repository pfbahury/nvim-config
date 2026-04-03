return {
  {
    "nvim-telescope/telescope.nvim",
    opts = {
      defaults = {
        file_ignore_patterns = {}, -- clear default ignore patterns
      },
      pickers = {
        find_files = {
          hidden = true, -- show hidden files
          no_ignore = true, -- show git-ignored files
          -- If you still want to skip .git folder:
          find_command = { "rg", "--files", "--hidden", "--glob", "!**/.git/*" },
        },
      },
    },
  },
}
