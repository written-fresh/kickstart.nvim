local M = {
  dedent_key = "<Cmd>lua require('custom.c-indent').dedent()<CR>",
}

function M.dedent()
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local before = #vim.api.nvim_get_current_line():match('^%s*')
  if before == 0 then return end
  vim.cmd.normal { args = { '<<' }, bang = true }
  local after = #vim.api.nvim_get_current_line():match('^%s*')
  vim.api.nvim_win_set_cursor(0, { row, math.max(0, col + after - before) })
end

return M
