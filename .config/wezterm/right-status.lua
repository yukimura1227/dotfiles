local wezterm = require 'wezterm'

wezterm.on('update-right-status', function(window, pane)
  -- NOTE: unix domain（mux）に接続していれば 'unix'、GUI プロセス内のペインなら 'local' になる
  local domain = '🔗 ' .. pane:get_domain_name()
  local date = wezterm.strftime '🕰 %H:%M:%S '
  local bat = ''
  for _, b in ipairs(wezterm.battery_info()) do
    bat = '🔋 ' .. string.format('%.0f%%', b.state_of_charge * 100)
  end
  window:set_right_status(wezterm.format {
    { Text = domain .. '   ' .. bat .. '   ' .. date },
  })
end)
