if vim.g.web_dev == false then
  return {}
end

return {
  -- Auto-closing HTML/JSX/TSX tags
  {
    "windwp/nvim-ts-autotag",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("nvim-ts-autotag").setup({
        opts = {
          enable_close = true,
          enable_rename = true,
          enable_close_on_slash = true,
        },
      })
    end,
  },

  -- Prettier formatters for Conform
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      local prettier = { "prettierd", "prettier", stop_after_first = true }
      opts.formatters_by_ft.javascript = prettier
      opts.formatters_by_ft.typescript = prettier
      opts.formatters_by_ft.javascriptreact = prettier
      opts.formatters_by_ft.typescriptreact = prettier
      opts.formatters_by_ft.json = prettier
      opts.formatters_by_ft.jsonc = prettier
      opts.formatters_by_ft.css = prettier
      opts.formatters_by_ft.scss = prettier
      opts.formatters_by_ft.html = prettier
      opts.formatters_by_ft.markdown = prettier
      opts.formatters_by_ft.yaml = prettier
    end,
  },

  -- Web LSP servers
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}
      vim.list_extend(opts.servers, { "ts_ls", "tailwindcss", "html", "cssls" })
    end,
  },

  -- Lightweight JS/TS linting via eslint_d (runs only when an ESLint config exists)
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufWritePost", "InsertLeave" },
    config = function()
      local lint = require("lint")
      lint.linters_by_ft = {
        javascript = { "eslint_d" },
        typescript = { "eslint_d" },
        javascriptreact = { "eslint_d" },
        typescriptreact = { "eslint_d" },
      }

      local eslint_configs = {
        "eslint.config.js",
        "eslint.config.mjs",
        "eslint.config.cjs",
        "eslint.config.ts",
        ".eslintrc",
        ".eslintrc.js",
        ".eslintrc.cjs",
        ".eslintrc.json",
        ".eslintrc.yml",
        ".eslintrc.yaml",
      }

      vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
        group = vim.api.nvim_create_augroup("WebLintConfig", { clear = true }),
        callback = function(ev)
          local ft = vim.bo[ev.buf].filetype
          if not lint.linters_by_ft[ft] or vim.fn.executable("eslint_d") ~= 1 then
            return
          end
          local bufname = vim.api.nvim_buf_get_name(ev.buf)
          if bufname ~= "" and vim.fs.root(bufname, eslint_configs) then
            pcall(lint.try_lint)
          end
        end,
      })
    end,
  },
}
