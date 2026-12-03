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

function M.indentexpr()
  local indent = require('nvim-treesitter').indentexpr()
  local lnum = vim.v.lnum
  if indent <= 0 or lnum <= 1 or not vim.fn.getline(lnum):match('^%s*$') then return indent end

  local previous = vim.fn.prevnonblank(lnum - 1)
  if previous == 0 then return indent end
  local line = vim.fn.getline(previous):gsub('%s+$', '')
  local node = vim.treesitter.get_node { pos = { previous - 1, #line - 1 } }
  while node do
    local parent = node:parent()
    if not parent then return indent end
    if parent:type() == 'translation_unit' then break end
    node = parent
  end

  if not node or select(3, node:range()) ~= previous - 1 then return indent end
  if node:type() == 'comment' then return 0 end

  -- A missing semicolon makes Tree-sitter treat a finished top-level value as a continuation.
  if node:type() == 'declaration' then
    local terminator = node:child(node:child_count() - 1)
    if terminator and terminator:type() == ';' and (not terminator:missing() or node:start() == previous - 1) then return 0 end
  end

  return indent
end

return M
