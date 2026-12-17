return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        -- Show dotfiles in the file explorer, file finder, and grep
        explorer = { hidden = true },
        files = { hidden = true },
        grep = { hidden = true },
      },
    },
  },
  keys = {
    {
      "<leader>sf",
      function()
        Snacks.picker.grep({ regex = false })
      end,
      desc = "Grep (literal/fixed string)",
    },
  },
}
