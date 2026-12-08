return {
  -- Fuzzy Finder (Telescope, lazy-loaded on keymaps/command)
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    keys = {
      { "<leader>ff", function() require("telescope.builtin").find_files() end, desc = "Find files" },
      { "<leader>fg", function() require("telescope.builtin").live_grep() end, desc = "Live grep" },
      { "<leader>fb", function() require("telescope.builtin").buffers() end, desc = "Buffers" },
      { "<leader>fh", function() require("telescope.builtin").help_tags() end, desc = "Help tags" },
    },
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("telescope").setup({
        defaults = {
          file_ignore_patterns = {
            "node_modules",
            "%.git/",
            "dist/",
            "build/",
            "%.lock",
          },
          mappings = {
            i = {
              ["<C-u>"] = false,
            },
          },
        },
      })
    end,
  },

  -- Autopairs (disabled in C/C++ to keep manual typing)
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = function()
      require("nvim-autopairs").setup({
        check_ts = true,
        enable_moveright = true,
        disable_filetype = { "TelescopePrompt", "spectre_panel", "c", "cpp" },
        ts_config = {
          lua = { "string" },
          javascript = { "template_string" },
        },
      })
    end,
  },

  -- Formatting on Save & Manual (conform.nvim)
  -- Note: C/C++ format_on_save stays disabled (manual via <leader>mp / :Format)
  {
    "stevearc/conform.nvim",
    event = { "BufReadPre", "BufNewFile" },
    cmd = { "ConformInfo" },
    opts = {
      formatters_by_ft = {
        c = { "clang-format" },
        cpp = { "clang-format" },
        lua = { "stylua" },
        sh = { "shfmt" },
        bash = { "shfmt" },
      },
      format_on_save = function(bufnr)
        local ft = vim.bo[bufnr].filetype
        if ft == "c" or ft == "cpp" then
          return nil
        end
        return {
          timeout_ms = 1000,
          lsp_format = "fallback",
        }
      end,
    },
    config = function(_, opts)
      require("conform").setup(opts)
    end,
  },

  -- Surround
  {
    "kylechui/nvim-surround",
    event = "VeryLazy",
    config = function()
      require("nvim-surround").setup()
    end,
  },

  -- Oil (File Explorer, without icon-pack decoration)
  {
    "stevearc/oil.nvim",
    config = function()
      require("oil").setup({
        default_file_explorer = true,
        delete_to_trash = true,
        skip_confirm_for_simple_edits = true,
        view_options = {
          show_hidden = true,
        },
      })
    end,
  },

  -- Productivity (WakaTime)
  {
    "wakatime/vim-wakatime",
    lazy = false,
    init = function()
      vim.g.wakatime_debug = 0
      vim.g.wakatime_ScreenSaverMode = 0
    end,
  },
}
