vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = { "*.html", "*.htm" },
  callback = function()
    vim.cmd("normal gg=G")
  end,
})
