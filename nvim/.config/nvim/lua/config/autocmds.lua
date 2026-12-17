-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
-- Custom highlights for oxocarbon theme with Snacks.nvim
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "oxocarbon",
  callback = function()
    local colors = {
      base09 = "#78a9ff", -- bright blue - for folder text
      base04 = "#dde1e6", -- light text
      base15 = "#82cfff", -- light blue for matches
      base10 = "#ee5396", -- hot pink/magenta! - for folder icons
    }

    -- Folder text
    vim.api.nvim_set_hl(0, "SnacksPickerDir", { fg = colors.base09, bold = true })
    vim.api.nvim_set_hl(0, "SnacksPickerFile", { fg = colors.base04 })
    vim.api.nvim_set_hl(0, "SnacksPickerMatch", { fg = colors.base15, bold = true })
    vim.api.nvim_set_hl(0, "Directory", { fg = colors.base09, bold = true })

    -- TARGET MINI.ICONS SPECIFICALLY!
    vim.api.nvim_set_hl(0, "MiniIconsAzure", { fg = colors.base10 })

    -- Also target the directory specific ones
    vim.api.nvim_set_hl(0, "MiniIconsDirectory", { fg = colors.base10 })
    vim.api.nvim_set_hl(0, "MiniIconsFile", { fg = colors.base04 })
  end,
})

-- Smarter `gf` for JS/TS: on an import/require/export path (e.g. "ui_components"),
-- ask the TypeScript LSP to resolve it, so aliases, tsconfig paths, node_modules
-- and index files all work. Falls back to the built-in `gf` everywhere else.
local js_filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" }

local function on_module_path()
  local ok, node = pcall(vim.treesitter.get_node)
  if not ok or not node then
    return false
  end
  while node and node:type() ~= "string" do
    node = node:parent()
  end
  if not node then
    return false
  end
  local parent = node:parent()
  if not parent then
    return false
  end
  local ptype = parent:type()
  if ptype == "import_statement" or ptype == "export_statement" then
    return true
  end
  -- require("x") / import("x")
  if ptype == "arguments" then
    local call = parent:parent()
    local fn = call and call:field("function")[1]
    local name = fn and vim.treesitter.get_node_text(fn, 0)
    return name == "require" or name == "import"
  end
  return false
end

local function smart_gf(buf)
  vim.keymap.set("n", "gf", function()
    if on_module_path() and #vim.lsp.get_clients({ bufnr = 0, method = "textDocument/definition" }) > 0 then
      vim.lsp.buf.definition()
    else
      vim.cmd("normal! gf")
    end
  end, { buffer = buf, desc = "Go to file (resolves JS/TS imports)" })
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = js_filetypes,
  callback = function(ev)
    smart_gf(ev.buf)
  end,
})

-- This file loads on VeryLazy, so cover buffers that were opened before it ran
for _, buf in ipairs(vim.api.nvim_list_bufs()) do
  if vim.api.nvim_buf_is_loaded(buf) and vim.tbl_contains(js_filetypes, vim.bo[buf].filetype) then
    smart_gf(buf)
  end
end
