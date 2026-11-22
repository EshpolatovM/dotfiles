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
}
