local group = vim.api.nvim_create_augroup('c-indent', { clear = true })

local function set_widths(buf)
  local options = vim.bo[buf]
  options.expandtab = true
  options.tabstop = 2
  options.shiftwidth = 2
  options.softtabstop = 2
end

vim.api.nvim_create_autocmd('FileType', {
  group = group,
  pattern = 'c',
  callback = function(event)
    set_widths(event.buf)
    -- Match clang-format's case labels and argument continuation.
    vim.bo[event.buf].cinoptions = ':0,(0,u0,Ws'
    vim.keymap.set('i', '<S-Tab>', require('custom.c-indent').dedent_key, { buffer = event.buf, desc = 'Dedent line' })
    local undo = 'setlocal expandtab< tabstop< shiftwidth< softtabstop< cinoptions< | silent! iunmap <buffer> <S-Tab>'
    local previous = vim.b[event.buf].undo_ftplugin
    vim.b[event.buf].undo_ftplugin = previous and (previous .. ' | ' .. undo) or undo
  end,
})

-- Reapply C widths after EditorConfig loads the project's settings.
vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile', 'BufFilePost' }, {
  group = group,
  callback = function(event)
    if vim.bo[event.buf].filetype == 'c' then set_widths(event.buf) end
  end,
})
