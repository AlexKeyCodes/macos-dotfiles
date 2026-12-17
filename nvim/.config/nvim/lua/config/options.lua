-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Put mise shims first on PATH so Ruby/Node (and Mason's LSPs) resolve per-project,
-- even when Neovim isn't launched from an activated shell or after :cd.
vim.env.PATH = vim.env.HOME .. "/.local/share/mise/shims:" .. vim.env.PATH

vim.filetype.add({
  extension = {
    njk = "html",
  },
})
