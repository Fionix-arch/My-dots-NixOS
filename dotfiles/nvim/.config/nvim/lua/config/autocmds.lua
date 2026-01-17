vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp", "java", "rust", "go", "javascript", "typescript" },
  callback = function()
    vim.opt_local.smartindent = true
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "python" },
  callback = function()
    vim.opt_local.smartindent = false
  end,
})

