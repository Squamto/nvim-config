return {
  {
    lazy = false,
    "supermaven-inc/supermaven-nvim",
    opts = {}
  },
  {
    {
      "CopilotC-Nvim/CopilotChat.nvim",
      dependencies = {
        { "nvim-lua/plenary.nvim", branch = "master" },
      },
      build = "make tiktoken",
      opts = {
        -- See Configuration section for options
      },
    },
  },
  {
    "github/copilot.vim",
    lazy = false,
  },
  -- {
  --   "olimorris/codecompanion.nvim",
  --   opts = {
  --     strategies = {
  --       inline = {
  --         adapter = "ollama"
  --       },
  --       chat = {
  --         adapter = "ollama"
  --       }
  --     }
  --   },
  --   dependencies = {
  --     "nvim-lua/plenary.nvim",
  --     "nvim-treesitter/nvim-treesitter",
  --   }
  -- },
  -- {
  --   {
  --     "echasnovski/mini.diff",
  --     opts = function(plugin)
  --       return {
  --         -- Disabled by default
  --         source = plugin.gen_source.none(),
  --       }
  --     end
  --   },
  -- }
}
