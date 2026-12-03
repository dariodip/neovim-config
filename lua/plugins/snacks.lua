return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          hidden = true, -- Show dotfiles
          ignored = true, -- Show .gitignored files
        },
      },
    },
  },
}
