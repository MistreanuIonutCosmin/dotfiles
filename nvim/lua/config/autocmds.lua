-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Open PDF files in Preview.app and show info in buffer
vim.api.nvim_create_autocmd("BufReadCmd", {
  group = vim.api.nvim_create_augroup("pdf_view", { clear = true }),
  pattern = { "*.pdf", "*.PDF" },
  callback = function()
    local filepath = vim.api.nvim_buf_get_name(0)
    vim.fn.system({ "open", filepath })
    local lines = {
      "PDF opened in Preview.app:",
      "",
      "  " .. vim.fn.fnamemodify(filepath, ":t"),
      "",
      "Press q to close this buffer.",
    }
    vim.bo.modifiable = true
    vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
    vim.bo.modifiable = false
    vim.bo.modified = false
    vim.bo.buftype = "nofile"
    vim.keymap.set("n", "q", "<cmd>bd<cr>", { buffer = true })
  end,
})
