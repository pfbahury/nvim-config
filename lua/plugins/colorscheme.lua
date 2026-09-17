return {
  {
    "rebelot/kanagawa.nvim",
    lazy = false,
    priority = 1000,

    opts = {
      theme = "wave",

      background = {
        dark = "wave",
        light = "lotus",
      },

      compile = false,
      undercurl = true,

      commentStyle = {
        italic = true,
      },

      keywordStyle = {
        italic = true,
      },

      statementStyle = {
        bold = true,
      },

      dimInactive = false,
      terminalColors = true,

      colors = {
        theme = {
          all = {
            ui = {
              -- Removes the background behind line numbers/sign column
              bg_gutter = "none",
            },
          },
        },
      },

      overrides = function(colors)
        return {
          -- Floating windows
          NormalFloat = {
            bg = "none",
          },

          FloatBorder = {
            bg = "none",
          },

          FloatTitle = {
            bg = "none",
          },
        }
      end,
    },
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "kanagawa-wave",
    },
  },
}
