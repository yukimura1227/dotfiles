-- NOTE: ペインを wezterm-mux-server 側で保持する（tmux 的な仕組み）
-- GUI が固まって kill しても、`wezterm connect unix` で再接続すればセッションが復帰する
return {
  unix_domains = {
    { name = 'unix' },
  },
  default_gui_startup_args = { 'connect', 'unix' },
}
