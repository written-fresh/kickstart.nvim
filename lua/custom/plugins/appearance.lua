-- Minimal presentation. Editing, LSP, completion and navigation stay in Kickstart.
vim.opt.laststatus = 3
vim.opt.showtabline = 0
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.numberwidth = 3
vim.opt.signcolumn = 'yes:1'
vim.opt.cursorlineopt = 'number'
vim.opt.list = false
vim.opt.fillchars:append { eob = ' ' }
vim.opt.shortmess:append 'I'
vim.opt.winborder = 'single'
vim.opt.guicursor = 'n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50,a:blinkon0'
vim.diagnostic.config { float = { border = 'single' } }

local statusline = require 'mini.statusline'
statusline.config.content.active = function()
  local mode, mode_hl = statusline.section_mode { trunc_width = 999 }
  local filename = statusline.section_filename { trunc_width = 999 }
  local basename = vim.fn.expand '%:t'
  if statusline.config.use_icons and vim.bo.buftype == '' and basename ~= '' then
    filename = MiniIcons.get('file', basename) .. ' ' .. filename
  end
  local diagnostics = statusline.section_diagnostics {
    trunc_width = 90,
    icon = '',
    signs = { ERROR = 'E', WARN = 'W', INFO = 'I', HINT = 'H' },
  }
  local location = statusline.section_location { trunc_width = 60 }
  return statusline.combine_groups {
    { hl = mode_hl, strings = { mode } },
    { hl = 'MiniStatuslineFilename', strings = { filename } },
    '%=',
    { hl = 'MiniStatuslineDevinfo', strings = { diagnostics } },
    { hl = 'MiniStatuslineFileinfo', strings = { location } },
  }
end
