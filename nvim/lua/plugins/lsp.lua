return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
    opts = {
      -- Servers managed by Mason (clangd kept for C; bashls uses Fedora's /usr/bin/bash-language-server)
      servers = { "clangd", "lua_ls", "marksman", "sqls" },
      system_servers = { "bashls" },
    },
    config = function(_, opts)
      local mason_servers = (opts and opts.servers) or { "clangd" }
      local system_servers = (opts and opts.system_servers) or {}

      -- Skip Mason installation for servers already provided by the system (e.g. NixOS)
      local server_bins = {
        clangd = "clangd",
        lua_ls = "lua-language-server",
        marksman = "marksman",
        sqls = "sqls",
        ts_ls = "typescript-language-server",
        tailwindcss = "tailwindcss-language-server",
        html = "vscode-html-language-server",
        cssls = "vscode-css-language-server",
      }
      local ensure_installed = {}
      for _, server in ipairs(mason_servers) do
        local bin = server_bins[server] or server
        if vim.fn.executable(bin) ~= 1 then
          table.insert(ensure_installed, server)
        end
      end

      require("mason").setup({
        PATH = "append",
      })
      require("mason-lspconfig").setup({
        ensure_installed = ensure_installed,
        automatic_enable = true,
      })

      -- C/C++ LSP config (READ-ONLY: preserved verbatim)
      vim.lsp.config("clangd", {
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--header-insertion=iwyu",
          "--fallback-style=llvm",
          "--query-driver=/usr/bin/gcc,/usr/bin/g++",
        },
      })

      -- Lua LSP configured for Neovim LuaJIT runtime
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            workspace = {
              checkThirdParty = false,
              library = { vim.env.VIMRUNTIME },
            },
            telemetry = { enable = false },
          },
        },
      })

      for _, server in ipairs(mason_servers) do
        vim.lsp.enable(server)
      end
      for _, server in ipairs(system_servers) do
        vim.lsp.enable(server)
      end

      -- Built-in Neovim 0.12 completion helpers (disabled in C/C++ buffers)
      local function is_before_closing_pair()
        local col = vim.api.nvim_win_get_cursor(0)[2]
        local line = vim.api.nvim_get_current_line()
        local next_char = line:sub(col + 1, col + 1)
        local delimiters = {
          [")"] = true,
          ["]"] = true,
          ["}"] = true,
          [">"] = true,
          ['"'] = true,
          ["'"] = true,
          ["`"] = true,
        }
        return delimiters[next_char] or false
      end

      vim.keymap.set("i", "<C-Space>", function()
        local ft = vim.bo.filetype
        if ft == "c" or ft == "cpp" then
          return ""
        end
        vim.lsp.completion.get()
        return ""
      end, { expr = true, silent = true, desc = "Trigger built-in LSP completion" })

      vim.keymap.set("i", "<Tab>", function()
        local ft = vim.bo.filetype
        if ft ~= "c" and ft ~= "cpp" and is_before_closing_pair() then
          return "<Right>"
        end
        return "<Tab>"
      end, { expr = true, silent = true, desc = "Skip closing pair (non-C/C++)" })

      vim.keymap.set("i", "<CR>", function()
        if vim.fn.pumvisible() ~= 0 and vim.fn.complete_info({ "selected" }).selected ~= -1 then
          return "<C-y>"
        end
        return "<CR>"
      end, { expr = true, silent = true, desc = "Accept selected completion or newline" })

      -- Buffer-local LSP Keymaps, Built-in Completion (non-C), and Semantic Tokens
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
        callback = function(ev)
          local key_opts = { buffer = ev.buf }
          local client = vim.lsp.get_client_by_id(ev.data.client_id)

          -- C / C++ uchun avtomatik takliflar, signature help va format-on-type ni o'chirish
          local ft = vim.bo[ev.buf].filetype
          if ft == "c" or ft == "cpp" or (client and client.name == "clangd") then
            if client then
              client.server_capabilities.completionProvider = nil
              client.server_capabilities.signatureHelpProvider = nil
              client.server_capabilities.documentOnTypeFormattingProvider = nil
            end
            if vim.lsp.inlay_hint then
              pcall(vim.lsp.inlay_hint.enable, false, { bufnr = ev.buf })
            end
            if vim.lsp.completion then
              pcall(vim.lsp.completion.enable, false, client and client.id, ev.buf)
            end
            vim.bo[ev.buf].omnifunc = ""
            vim.bo[ev.buf].completefunc = ""
            if vim.fn.exists("+autocomplete") == 1 then
              vim.bo[ev.buf].autocomplete = false
            end
          else
            -- Enable built-in Neovim LSP completion for non-C/C++ buffers
            vim.bo[ev.buf].completeopt = "menuone,noselect,popup"
            if vim.fn.exists("+autocomplete") == 1 then
              vim.bo[ev.buf].autocomplete = true
            end
            if client and client:supports_method("textDocument/completion") then
              vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
            end
          end

          -- Enable semantic tokens explicitly when supported
          if client and vim.tbl_get(client.server_capabilities, "semanticTokensProvider", "full") then
            if vim.lsp.semantic_tokens then
              if vim.lsp.semantic_tokens.enable then
                pcall(vim.lsp.semantic_tokens.enable, true, { bufnr = ev.buf, client_id = client.id })
              elseif vim.lsp.semantic_tokens.start then
                pcall(vim.lsp.semantic_tokens.start, ev.buf, client.id)
              end
            end
          end

          vim.keymap.set("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", key_opts, { desc = "LSP: Definition" }))
          vim.keymap.set("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", key_opts, { desc = "LSP: References" }))
          vim.keymap.set("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", key_opts, { desc = "LSP: Hover" }))
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, vim.tbl_extend("force", key_opts, { desc = "LSP: Code action" }))
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", key_opts, { desc = "LSP: Rename" }))
          vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, vim.tbl_extend("force", key_opts, { desc = "Diagnostic: Open float" }))
        end,
      })
    end,
  },
}
