local state_dir = vim.env.XDG_STATE_HOME
if not state_dir or state_dir == '' then state_dir = vim.fn.expand '~/.local/state' end
local override_file = state_dir .. '/scheduled-theme/override'

local function theme_override(timestamp)
  if vim.fn.filereadable(override_file) == 0 then return end
  local ok, lines = pcall(vim.fn.readfile, override_file, '', 1)
  if not ok or not lines[1] then return end
  local mode, expires = lines[1]:match '^(%a+) (%d+)$'
  if (mode == 'light' or mode == 'dark') and tonumber(expires) > timestamp then return mode end
end

-- Light from 07:00 until 17:30, Rosé Pine Moon for the evening.
local function update_theme()
  local timestamp = os.time()
  local now = os.date('*t', timestamp)
  local minutes = now.hour * 60 + now.min
  local daytime = minutes >= 7 * 60 and minutes < 17 * 60 + 30
  local background = theme_override(timestamp) or (daytime and 'light' or 'dark')
  local colorscheme = background == 'light' and 'vscode_modern' or 'rose-pine'
  if vim.o.background == background and vim.g.colors_name == colorscheme then return end
  vim.o.background = background
  vim.cmd.colorscheme(background == 'light' and 'vscode_modern' or 'rose-pine-moon')
end

vim.keymap.set('n', '<leader>tt', function()
  vim.system({ vim.fn.expand '~/.local/bin/scheduled-theme', 'toggle-dark' }, { text = true }, vim.schedule_wrap(function(result)
    if result.code == 0 then
      update_theme()
      vim.notify(vim.trim(result.stdout))
    else
      vim.notify(vim.trim(result.stderr), vim.log.levels.ERROR)
    end
  end))
end, { desc = 'Toggle shared dark theme' })

update_theme()
local group = vim.api.nvim_create_augroup('scheduled-theme', { clear = true })
local timer = vim.uv.new_timer()
timer:start(1000, 1000, vim.schedule_wrap(update_theme))
vim.api.nvim_create_autocmd('FocusGained', { group = group, callback = update_theme })
vim.api.nvim_create_autocmd('VimLeavePre', {
  group = group,
  once = true,
  callback = function()
    timer:stop()
    timer:close()
  end,
})
