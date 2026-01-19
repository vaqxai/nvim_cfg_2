return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ':tsupdate'
  },

  {
    "nosduco/remote-sshfs.nvim",
    dependencies = {
      "nvim-telescope/telescope.nvim",
      "nvim-lua/plenary.nvim"
    },
    opts = {}
  },

  {
    "AckslD/swenv.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "folke/snacks.nvim"
    },
    opts = {},
    fd = "python",
    keys = {
      { ",v", ":lua require('swenv.api').pick_venv()<CR>", desc = "Pick VEnv" },
    }
  },

  {
    "ojroques/vim-oscyank",
    branch = "main",
    keys = {
      { "<leader>y", "<Plug>OSCYankOperator", mode = "n", desc = "OSCYank" },
      { "<leader>yy", "<leader>y_", mode = "n", remap = true },
      { "<leader>y", "<Plug>OSCYankVisual", mode = "v" },
    },
  },

  {
    "tpope/vim-surround",
    keys = { { "cs" }, { "ys" }, { "ds" } }
  },

  {
    "tpope/vim-repeat",
    lazy = false
  },

    {
        "nvim-tree/nvim-tree.lua",
        opts = {
            view = {
                number = true,
                relativenumber = true,
            },
            renderer = {
                indent_width=2
            }
        }
    },

    {
      "linux-cultist/venv-selector.nvim",
      dependencies = {
        "neovim/nvim-lspconfig",
        { "nvim-telescope/telescope.nvim", branch = "0.1.x", dependencies = { "nvim-lua/plenary.nvim" } }, -- optional: you can also use fzf-lua, snacks, mini-pick instead.
      },
      ft = "python", -- Load when opening Python files
      keys = {
        { ",v", "<cmd>VenvSelect<cr>" }, -- Open picker on keymap
      },
      opts = { -- this can be an empty lua table - just showing below for clarity.
          search = {}, -- if you add your own searches, they go here.
          options = {} -- if you add plugin options, they go here.
      },
    },

    {
        "lewis6991/hover.nvim",
        event = "VeryLazy", -- Load efficiently
        config = function()
            require("hover").setup({
                init = function()
                    -- Require providers
                    require("hover.providers.lsp")
                    -- require("hover.providers.gh") -- Optional: Github
                    -- require("hover.providers.man") -- Optional: Man pages
                end,
                preview_opts = {
                    border = "rounded",
                },
                title = true,
                preview_window = false,
            })

            -- Keymaps
            vim.keymap.set("n", "K", require("hover").hover, { desc = "hover.nvim" })
            vim.keymap.set("n", "gK", require("hover").hover_select, { desc = "hover.nvim (select)" })

            -- Mouse support (optional)
            -- vim.keymap.set("n", "<MouseMove>", require("hover").hover_mouse, { desc = "hover.nvim (mouse)" })
        end,
    }
}

