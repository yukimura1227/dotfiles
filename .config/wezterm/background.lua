local wezterm = require 'wezterm'

local extraAssetsDir = wezterm.config_dir .. '/extraAssets'

-- NOTE: background レイヤーを使うと window_background_gradient は無効になるため、
-- グラデーションはここでベースレイヤーとして定義する
local baseBackground = {
  source = {
    Gradient = {
      orientation = { Linear = { angle = 45.0 } },
      colors = {
        '#10001A',
        '#10001A',
        '#10002A',
        '#10003A',
        '#18003F',
      },
      interpolation = 'Linear',
      blend = 'Rgb',
    },
  },
  width = '100%',
  height = '100%',
  opacity = 0.95,
}

wezterm.on('user-var-changed', function(window, pane, name, value)
  if name ~= 'random_character' then
    return
  end

  local overrides = window:get_config_overrides() or {}

  if value == 'off' then
    overrides.background = { baseBackground }
    window:set_config_overrides(overrides)
    return
  end

  local images = wezterm.glob(extraAssetsDir .. '/*.png')
  if #images == 0 then
    return
  end

  local idx = math.random(1, #images)
  overrides.background = {
    baseBackground,
    {
      source = { File = images[idx] },
      repeat_x = 'NoRepeat',
      repeat_y = 'NoRepeat',
      horizontal_align = 'Right',
      vertical_align = 'Top',
      width = '30%',
      height = '30%',
    },
  }
  window:set_config_overrides(overrides)
end)

return {
  background = { baseBackground },
}
