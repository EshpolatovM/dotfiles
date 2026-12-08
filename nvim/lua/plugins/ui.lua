return {
  -- Minimal git signs in signcolumn + hunk navigation/actions
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local map = function(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
        end

        map("n", "]c", function()
          if vim.wo.diff then
            vim.cmd.normal({ "]c", bang = true })
          else
            gs.nav_hunk("next")
          end
        end, "Git: Next hunk")

        map("n", "[c", function()
          if vim.wo.diff then
            vim.cmd.normal({ "[c", bang = true })
          else
            gs.nav_hunk("prev")
          end
        end, "Git: Prev hunk")

        map("n", "<leader>gs", gs.stage_hunk, "Git: Stage hunk")
        map("n", "<leader>gr", gs.reset_hunk, "Git: Reset hunk")
        map("n", "<leader>gp", gs.preview_hunk, "Git: Preview hunk")
        map("n", "<leader>gb", gs.blame_line, "Git: Blame line")
      end,
    },
  },
}
