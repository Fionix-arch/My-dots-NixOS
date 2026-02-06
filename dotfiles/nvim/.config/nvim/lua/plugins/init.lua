local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

require("plugins.config.term_popup").setup()
require("lazy").setup({
   require 'plugins.plugins.oil',
   require 'plugins.plugins.treesitter',
   require 'plugins.plugins.lsp',
   require 'plugins.plugins.cmp',
   require 'plugins.themes.tokyonight',
   -- require 'plugins.themes.koda',
   -- require 'plugins.themes.everviolet',
   require 'plugins.plugins.db_ui',
   require 'plugins.plugins.autopairs',
   require 'plugins.plugins.comment'
})
