if true then
  return {
    {
      "folke/snacks.nvim",
      priority = 1000,
      lazy = false,
      opts = {
        image = {
          enabled = true,
        }
      }
    },
    -- {
    --   "MeanderingProgrammer/render-markdown.nvim",
    --   ft = { "markdown", "quarto" },
    --
    --   dependencies = {
    --     "nvim-treesitter/nvim-treesitter",
    --   },
    --
    --   opts = {
    --     file_types = { "markdown", "quarto" },
    --
    --     latex = {
    --       enabled = true,
    --       inline = true,
    --       block = true,
    --       converter = { "latex2text" },
    --       position = "center",
    --     },
    --   },
    -- },
    {
      "benlubas/molten-nvim",
      dependencies = {
        -- "3rd/image.nvim",
        "folke/snacks.nvim"
      },
      init = function()
        -- Image rendering
        vim.g.molten_image_provider = "snacks.nvim"
        vim.g.molten_image_location = "virt"

        -- Inline output in the Neovim buffer
        vim.g.molten_virt_text_output = true
        -- vim.g.molten_virt_lines_off_by_1 = true

        -- Do not open a floating output window automatically
        -- vim.g.molten_auto_open_output = false

        -- Output formatting
        -- vim.g.molten_wrap_output = true
        -- vim.g.molten_output_win_max_height = 20
      end,
      config = function()
        require("notebook-keymap")
      end
      -- init = function ()
      --   vim.g.molten_auto_open_output = false
      -- end
    },
    { -- directly open ipynb files as quarto docuements
      -- and convert back behind the scenes
      'GCBallesteros/jupytext.nvim',
      opts = {
        custom_language_formatting = {
          python = {
            extension = 'qmd',
            style = 'quarto',
            force_ft = 'quarto',
          },
          r = {
            extension = 'qmd',
            style = 'quarto',
            force_ft = 'quarto',
          },
        },
      },
    },
    {
      "quarto-dev/quarto-nvim",
      ft = { "quarto", "markdown" },
      dependencies = {
        "jmbuhr/otter.nvim",
        "neovim/nvim-lspconfig",
        "benlubas/molten-nvim"
      },
      opts = {
        lspFeatures = {
          enabled = true,
          chunks = "all",
          languages = { "python" },

          diagnostics = {
            enabled = true,
            triggers = { "BufWritePost" }
          },

          completion = {
            enabled = true,
          }
        },

        codeRunner = {
          enabled = true,
          default_method = "molten",

          ft_runners = {
            python = "molten"
          }
        }
      }
    }
  }
elseif false then
  return {
    {
      'nghiant03/jove.nvim',
      lazy = false,
      opts = {
        auto_kernel = true,
      },
    },
    {
      "folke/snacks.nvim",
      priority = 1000,
      lazy = false,
      opts = {}
    },
  }
elseif false then
  return {
    {
      'goerz/jupytext.nvim',
      opts = {}, -- see Options
    }
  }
elseif false then
  return {
    {
      "ajbucci/ipynb.nvim",
      opts = {},
    },
    {
      "folke/snacks.nvim",
      priority = 1000,
      lazy = false,
      opts = {}
    },
    {
      "MeanderingProgrammer/render-markdown.nvim",
      ft = { "markdown", "ipynb" },
      opts = {
        overrides = {
          filetype = {
            ipynb = {
              -- Optional: keep the cursor line rendered in the notebook facade.
              anti_conceal = { enabled = false },
            },
          },
        },
      },
    }
  }
else
  return {}
end
