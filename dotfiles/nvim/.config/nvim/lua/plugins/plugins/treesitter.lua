return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.config").setup({
      highlight = { enable = true },
      ensure_installed = { "lua", "vim", "vimdoc", "python", "c", "cpp" },
    })
  end,
}
