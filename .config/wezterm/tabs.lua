local wezterm = require 'wezterm'

local function basename(s)
  return string.gsub(s, "(.*[/\\])(.*)", "%2")
end

-- NOTE: unix domain などマルチプレクサ経由のペインでは foreground_process_name が空になるため、
-- mux server 側で決まるペインタイトル（シェルが上書きしなければプロセス名）で代用する
local function getProcessName(pane)
  if pane.foreground_process_name ~= '' then
    return basename(pane.foreground_process_name)
  end
  return pane.title
end

local function detectIcon(processName)
  local nerdIconsMapping = {
    -- editor
    Vim     = wezterm.nerdfonts.dev_vim,
    -- shell
    bash    = wezterm.nerdfonts.dev_terminal,
    zsh     = wezterm.nerdfonts.dev_terminal,
    -- programming lanuage
    ruby    = wezterm.nerdfonts.dev_ruby,
    node    = wezterm.nerdfonts.md_nodejs,
    -- git
    tig     = wezterm.nerdfonts.md_git,
    lazygit = wezterm.nerdfonts.md_git,

    -- find tool
    fzf     = wezterm.nerdfonts.md_feature_search_outline,
    rg      = wezterm.nerdfonts.md_feature_search_outline,
    grep    = wezterm.nerdfonts.md_feature_search_outline,
    find    = wezterm.nerdfonts.md_feature_search_outline,
    yazi    = wezterm.nerdfonts.md_file_tree_outline,

    -- misc
    ssh     = wezterm.nerdfonts.mdi_server,
    top     = wezterm.nerdfonts.mdi_monitor,
    docker  = wezterm.nerdfonts.dev_docker,
  }
  local icon = nerdIconsMapping[processName]
  if icon then
    return icon .. ' '
  else
    return ''
  end
end

local function tabTitle(tab)
  local processName = getProcessName(tab.active_pane)
  local icon = detectIcon(processName)
  local tabText = (tab.tab_index+1) .. ':  ' .. icon .. '  ' .. processName
  return tabText
end

wezterm.on('format-tab-title', function(tab, tabs, panes, config, hover, maxWidth)
    local background      = '#100030'
    local foreground      = '#808080'
    local edge_foreground = 'none'
    local edge_background = 'none'

    if tab.is_active then
      background      = '#400070'
      edge_foreground = background
      foreground      = '#FFFFFF'
    end

    local title = tabTitle(tab)
    title = wezterm.truncate_right(title, maxWidth)

    return {
      { Background = { Color = edge_background } },
      { Foreground = { Color = edge_foreground } },
      { Background = { Color = background } },
      { Foreground = { Color = foreground } },
      { Text = title },
    }
  end
)
