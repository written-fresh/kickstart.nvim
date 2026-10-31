-- White and graphite, matching the terminal. Reuses the installed mini.nvim.
vim.o.background = 'light'
vim.o.termguicolors = true

require('mini.base16').setup {
  palette = {
    base00 = '#ffffff',
    base01 = '#f5f5f5',
    base02 = '#e1e1e1',
    base03 = '#767676',
    base04 = '#606060',
    base05 = '#242424',
    base06 = '#171717',
    base07 = '#080808',
    base08 = '#454545',
    base09 = '#555555',
    base0A = '#333333',
    base0B = '#505050',
    base0C = '#484848',
    base0D = '#303030',
    base0E = '#242424',
    base0F = '#606060',
  },
}
vim.g.colors_name = 'graphite'

local groups = {
  Normal = { fg = '#242424', bg = '#ffffff' },
  NormalNC = { fg = '#242424', bg = '#ffffff' },
  NormalFloat = { fg = '#242424', bg = '#ffffff' },
  FloatBorder = { fg = '#c7c7c7', bg = '#ffffff' },
  FloatTitle = { fg = '#333333', bg = '#ffffff', bold = true },
  SignColumn = { bg = '#ffffff' },
  LineNr = { fg = '#969696', bg = '#ffffff' },
  CursorLineNr = { fg = '#333333', bg = '#ffffff', bold = true },
  WinSeparator = { fg = '#d0d0d0', bg = '#ffffff' },
  EndOfBuffer = { fg = '#ffffff', bg = '#ffffff' },
  Visual = { bg = '#d8d8d8' },
  Search = { fg = '#242424', bg = '#dedede' },
  IncSearch = { fg = '#ffffff', bg = '#454545' },
  CurSearch = { fg = '#ffffff', bg = '#454545' },
  MatchParen = { fg = '#171717', bg = '#e9e9e9', bold = true },
  Comment = { fg = '#767676', italic = false },
  Keyword = { fg = '#242424', bold = true },
  Conditional = { fg = '#242424', bold = true },
  Repeat = { fg = '#242424', bold = true },
  Statement = { fg = '#242424', bold = true },
  Type = { fg = '#333333', bold = true },
  String = { fg = '#505050' },
  Function = { fg = '#303030' },
  Pmenu = { fg = '#333333', bg = '#f5f5f5' },
  PmenuSel = { fg = '#171717', bg = '#d8d8d8' },
  PmenuSbar = { bg = '#ededed' },
  PmenuThumb = { bg = '#b0b0b0' },
  StatusLine = { fg = '#505050', bg = '#f3f3f3' },
  StatusLineNC = { fg = '#767676', bg = '#f3f3f3' },
  MiniStatuslineDevinfo = { fg = '#606060', bg = '#f3f3f3' },
  MiniStatuslineFilename = { fg = '#333333', bg = '#f3f3f3' },
  MiniStatuslineFileinfo = { fg = '#606060', bg = '#f3f3f3' },
  MiniStatuslineInactive = { fg = '#767676', bg = '#f3f3f3' },
  TelescopeNormal = { fg = '#242424', bg = '#ffffff' },
  TelescopeBorder = { fg = '#c7c7c7', bg = '#ffffff' },
  TelescopeTitle = { fg = '#333333', bg = '#ffffff', bold = true },
  TelescopeSelection = { fg = '#171717', bg = '#ededed' },
  TelescopeMatching = { fg = '#242424', bold = true, underline = true },
  WhichKey = { fg = '#242424', bold = true },
  WhichKeyGroup = { fg = '#505050' },
  WhichKeyDesc = { fg = '#333333' },
  BlinkCmpMenu = { link = 'Pmenu' },
  BlinkCmpMenuBorder = { link = 'FloatBorder' },
  BlinkCmpMenuSelection = { link = 'PmenuSel' },
  BlinkCmpDoc = { link = 'NormalFloat' },
  BlinkCmpDocBorder = { link = 'FloatBorder' },
  -- Preserve meaning for diagnostics and changes without coloring all syntax.
  DiagnosticError = { fg = '#a13e3e' },
  DiagnosticWarn = { fg = '#86631d' },
  DiagnosticInfo = { fg = '#4c6474' },
  DiagnosticHint = { fg = '#687368' },
  DiagnosticUnderlineError = { sp = '#a13e3e', undercurl = true },
  DiagnosticUnderlineWarn = { sp = '#86631d', undercurl = true },
  DiagnosticUnderlineInfo = { sp = '#4c6474', underline = true },
  DiagnosticUnderlineHint = { sp = '#687368', underline = true },
  GitSignsAdd = { fg = '#56734f', bg = '#ffffff' },
  GitSignsChange = { fg = '#86631d', bg = '#ffffff' },
  GitSignsDelete = { fg = '#a13e3e', bg = '#ffffff' },
  DiffAdd = { bg = '#edf3ed' },
  DiffChange = { bg = '#f4f1e7' },
  DiffDelete = { fg = '#a13e3e', bg = '#f8eded' },
  DiffText = { bg = '#e7e2cf' },
}
-- Keep Tree-sitter emphasis consistent with the basic syntax groups.
for capture, group in pairs {
  ['@keyword'] = 'Keyword',
  ['@keyword.conditional'] = 'Conditional',
  ['@keyword.repeat'] = 'Repeat',
  ['@keyword.function'] = 'Keyword',
  ['@type'] = 'Type',
  ['@string'] = 'String',
  ['@comment'] = 'Comment',
} do
  groups[capture] = { link = group }
end
for severity, color in pairs { Error = '#a13e3e', Warn = '#86631d', Info = '#4c6474', Hint = '#687368' } do
  for _, kind in ipairs { 'Sign', 'Floating', 'VirtualText' } do
    groups['Diagnostic' .. kind .. severity] = { fg = color, bg = '#ffffff' }
  end
end
for _, mode in ipairs { 'Normal', 'Insert', 'Visual', 'Replace', 'Command', 'Other' } do
  groups['MiniStatuslineMode' .. mode] = { fg = '#242424', bg = '#dedede', bold = true }
end
for group, value in pairs(groups) do
  vim.api.nvim_set_hl(0, group, value)
end
