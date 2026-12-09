vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
  group = vim.api.nvim_create_augroup("UserAutoSave", { clear = true }),
  callback = function()
    if vim.bo.modified and not vim.bo.readonly and vim.bo.buftype == "" then
      pcall(vim.cmd, "silent! write")
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserNoFormatYaml", { clear = true }),
  pattern = { "yaml", "yml" },
  callback = function()
    vim.b.autoformat = false
  end,
})
