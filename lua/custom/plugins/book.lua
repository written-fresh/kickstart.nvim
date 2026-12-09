local chapter = 'https://craftinginterpreters.com/chunks-of-bytecode.html'
local converter = vim.fn.stdpath('config') .. '/lua/custom/plugins/book-markdown.py'
local buffer

require('render-markdown').setup {
  ignore = function(buf) return not vim.b[buf].clox_book end,
  anti_conceal = { enabled = false },
  sign = { enabled = false },
}

local function set_text(buf, text)
  vim.bo[buf].modifiable = true
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(vim.trim(text), '\n', { plain = true }))
  vim.bo[buf].modifiable = false
end

vim.api.nvim_create_user_command('CloxBook', function()
  if not buffer or not vim.api.nvim_buf_is_valid(buffer) then
    local buf = vim.api.nvim_create_buf(false, true)
    buffer = buf
    vim.api.nvim_buf_set_name(buf, 'cloxbook://chunks-of-bytecode.md')
    vim.b[buf].clox_book = true
    vim.bo[buf].modeline = false
    vim.bo[buf].bufhidden = 'wipe'
    set_text(buf, 'Loading Chunks of Bytecode…')

    vim.system({ 'python3', '-B', converter, chapter }, {
      text = true,
      env = { PYTHONPATH = vim.fn.expand '~/.local/opt/html2text/usr/lib/python3/dist-packages' },
    }, vim.schedule_wrap(function(result)
      if not vim.api.nvim_buf_is_valid(buf) then return end
      if result.code == 0 then
        set_text(buf, result.stdout)
        vim.bo[buf].filetype = 'markdown'
      else
        set_text(buf, 'Could not load the chapter.\n' .. (result.stderr or ''))
      end
    end))
    vim.keymap.set('n', 'q', '<Cmd>close<CR>', { buffer = buf, desc = 'Close book panel' })
  end

  local existing = vim.fn.bufwinid(buffer)
  if existing ~= -1 then
    vim.api.nvim_set_current_win(existing)
    return
  end

  local width = math.max(1, math.min(76, math.floor(vim.o.columns * 0.45)))
  local win = vim.api.nvim_open_win(buffer, true, { split = 'right', win = -1, width = width })
  local options = vim.wo[win]
  options.number = false
  options.relativenumber = false
  options.signcolumn = 'no'
  options.foldcolumn = '0'
  options.winfixwidth = true
  options.wrap = true
  options.linebreak = true
end, { desc = 'Read Chunks of Bytecode in a Markdown side panel' })
