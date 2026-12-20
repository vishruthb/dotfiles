vim.opt.relativenumber = false
vim.opt.number = true
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.wrap = false
vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.updatetime = 250
vim.opt.timeoutlen = 400

vim.diagnostic.config {
  virtual_text = {
    prefix = "*",
    spacing = 2,
  },
  severity_sort = true,
  float = {
    border = "rounded",
    source = "if_many",
  },
}

-- NvChad v2 statusline still calls the old name on newer Neovim.
if vim.lsp and vim.lsp.get_clients then
  vim.lsp.get_active_clients = vim.lsp.get_clients
end
