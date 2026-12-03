-- Light from 07:00 until 17:30, Rosé Pine Moon for the evening.
local function update_theme()
  local now = os.date '*t'
  local minutes = now.hour * 60 + now.min
  local daytime = minutes >= 7 * 60 and minutes < 17 * 60 + 30
  local background = daytime and 'light' or 'dark'
  local colorscheme = daytime and 'vscode_modern' or 'rose-pine'
  if vim.o.background == background and vim.g.colors_name == colorscheme then return end
  vim.o.background = background
  vim.cmd.colorscheme(daytime and 'vscode_modern' or 'rose-pine-moon')
end

update_theme()
local timer = vim.uv.new_timer()
timer:start(30000, 30000, vim.schedule_wrap(update_theme))
vim.api.nvim_create_autocmd('FocusGained', { callback = update_theme })
vim.api.nvim_create_autocmd('VimLeavePre', {
  once = true,
  callback = function()
    timer:stop()
    timer:close()
  end,
})
