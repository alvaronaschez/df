-- load standard vis module, providing parts of the Lua API, sets _G.vis
require('vis')
-- https://codeberg.org/muhq/vis-lspc
-- clone the repo in ~/.config/vis/plugins
require('plugins/vis-lspc')

vis.events.subscribe(vis.events.INIT, function()
  -- Your global configuration options
end)

vis.events.subscribe(vis.events.WIN_OPEN, function(win)
  -- Your per-window configuration options e.g.
  -- vis:command('set number')
  vis:command('set theme mono')
  vis:command('set tabwidth 2')
  vis:command('set expandtab on')
  vis:command('set autoindent on')
  vis:command('set relativenumbers on')
  vis:command('set ignorecase')

  local ft = win.syntax

  if ft == 'python' then
    vis:command('set tabwidth 4')
  elseif ft == 'c' or ft == 'java' then
    vis:command('set tabwidth 2')
  end
end)
