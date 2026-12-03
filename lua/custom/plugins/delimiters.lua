-- Nested pairs use existing theme colors instead of a custom palette.
vim.pack.add { 'https://github.com/HiPhish/rainbow-delimiters.nvim' }
require('rainbow-delimiters.setup').setup {
  highlight = { '@keyword', '@type', '@string', '@function', '@number' },
}
