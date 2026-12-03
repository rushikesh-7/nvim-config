return{
  {
    "tpope/vim-fugitive"
  },

  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require('gitsigns').setup()

      -- `:Gitsigns diffthis` uses Neovim's DiffAdd/DiffDelete groups.
      -- Reapply these after colorscheme changes so the diff stays easy to scan.
      local function set_diff_highlights()
        vim.api.nvim_set_hl(0, "DiffAdd", { bg = "#263b2b", fg = "#a6e3a1" })
        vim.api.nvim_set_hl(0, "DiffDelete", { bg = "#432b2b", fg = "#f38ba8" })
      end
      set_diff_highlights()
      vim.api.nvim_create_autocmd("ColorScheme", {
        callback = set_diff_highlights,
        desc = "Keep Git diff additions green and deletions red",
      })

      vim.keymap.set("n", "]c", ":Gitsigns next_hunk<CR>", { noremap = true, silent = true })
      vim.keymap.set("n", "[c", ":Gitsigns prev_hunk<CR>", { noremap = true, silent = true }) 
      vim.keymap.set("n", "<leader>gp", ":Gitsigns preview_hunk<CR>", {})
      vim.keymap.set("n", "<leader>gb", ":Gitsigns toggle_current_line_blame<CR>", {})
      vim.keymap.set("n", "<leader>gd", ":Gitsigns diffthis<CR>", {})
    end
  }
}
