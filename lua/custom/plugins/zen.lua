local zen = require 'zen-mode'
zen.setup {
  window = {
    width = function() return math.max(1, math.floor(math.min(100, vim.o.columns * 0.88))) end,
    options = {
      number = false,
      relativenumber = false,
      signcolumn = 'no',
      foldcolumn = '0',
      colorcolumn = '',
      winbar = '',
    },
  },
  plugins = {
    options = { laststatus = 0 },
    twilight = { enabled = false },
  },
}

vim.api.nvim_create_user_command('Zen', function() zen.toggle() end, { desc = 'Toggle distraction-free editing' })
