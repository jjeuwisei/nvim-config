
-- Only enable clangd if it is installed
if vim.fn.executable("clangd") == 1 then
  vim.lsp.config("clangd", {
    cmd = { "clangd" },
    filetypes = { "c", "cpp" },
    root_markers = {
      "compile_commands.json",
      "compile_flags.txt",
      ".clangd",
      ".git",
    },
  })

  vim.lsp.enable("clangd")
end

-- Diagnostics
vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  underline = true,
  update_in_insert = false,
})

-- LSP keybindings
local map = vim.keymap.set

map("n", "gd", vim.lsp.buf.definition)
map("n", "gr", vim.lsp.buf.references)
map("n", "K", vim.lsp.buf.hover)
map("n", "<leader>rn", vim.lsp.buf.rename)
map("n", "<leader>d", vim.diagnostic.open_float)
map("n", "[d", function()
  vim.diagnostic.jump({ count = -1 })
end)
map("n", "]d", function()
  vim.diagnostic.jump({ count = 1 })
end)

