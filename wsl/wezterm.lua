local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- ─── Font ─────────────────────────────────────────────────────────────────────
config.font = wezterm.font("IosevkaTerm Nerd Font")
config.font_size = 14.0

-- ─── Shell (launch WSL with zsh) ──────────────────────────────────────────────
config.default_prog = { "wsl.exe", "--", "zsh", "-l" }

-- ─── Window ───────────────────────────────────────────────────────────────────
config.window_background_opacity = 0.95
config.window_decorations = "RESIZE"
config.window_padding = { left = 4, right = 4, top = 4, bottom = 4 }

-- ─── Cursor ───────────────────────────────────────────────────────────────────
config.default_cursor_style = "BlinkingBlock"
config.cursor_blink_rate = 500

-- ─── Tab bar ──────────────────────────────────────────────────────────────────
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false
config.hide_tab_bar_if_only_one_tab = false

-- ─── Aubergine theme ──────────────────────────────────────────────────────────
config.colors = {
  foreground    = "#F1E9ED",
  background    = "#2C001E",
  cursor_bg     = "#772953",
  cursor_fg     = "#F1E9ED",
  cursor_border = "#772953",
  selection_bg  = "#5E2750",
  selection_fg  = "#F1E9ED",

  ansi = {
    "#2C001E", -- black
    "#772953", -- red
    "#AE93A7", -- green
    "#AD7E97", -- yellow
    "#77216F", -- blue
    "#925375", -- magenta
    "#9F639A", -- cyan
    "#F1E9ED", -- white
  },
  brights = {
    "#56334B", -- bright black
    "#843E64", -- bright red
    "#C8A9BA", -- bright green
    "#C8A6C5", -- bright yellow
    "#924D8B", -- bright blue
    "#9F6986", -- bright magenta
    "#C19BBE", -- bright cyan
    "#F1E8F0", -- bright white
  },

  tab_bar = {
    background = "#2C001E",
    active_tab = {
      bg_color  = "#5E2750",
      fg_color  = "#F1E9ED",
      intensity = "Bold",
    },
    inactive_tab = {
      bg_color = "#2C001E",
      fg_color = "#9F6986",
    },
    inactive_tab_hover = {
      bg_color = "#411934",
      fg_color = "#BB94A9",
    },
    new_tab = {
      bg_color = "#2C001E",
      fg_color = "#9F6986",
    },
    new_tab_hover = {
      bg_color = "#411934",
      fg_color = "#BB94A9",
    },
  },
}

-- ─── Keybindings (Windows keyboard, mirrors Kitty layout) ─────────────────────
local act = wezterm.action

config.keys = {
  -- Tabs
  { key = "t", mods = "CTRL|SHIFT", action = act.SpawnTab("CurrentPaneDomain") },
  { key = "w", mods = "CTRL|SHIFT", action = act.CloseCurrentTab({ confirm = false }) },
  { key = "RightArrow", mods = "CTRL|SHIFT", action = act.ActivateTabRelative(1) },
  { key = "LeftArrow",  mods = "CTRL|SHIFT", action = act.ActivateTabRelative(-1) },

  -- Switch tabs by number
  { key = "1", mods = "CTRL", action = act.ActivateTab(0) },
  { key = "2", mods = "CTRL", action = act.ActivateTab(1) },
  { key = "3", mods = "CTRL", action = act.ActivateTab(2) },
  { key = "4", mods = "CTRL", action = act.ActivateTab(3) },
  { key = "5", mods = "CTRL", action = act.ActivateTab(4) },
  { key = "6", mods = "CTRL", action = act.ActivateTab(5) },
  { key = "7", mods = "CTRL", action = act.ActivateTab(6) },
  { key = "8", mods = "CTRL", action = act.ActivateTab(7) },
  { key = "9", mods = "CTRL", action = act.ActivateTab(8) },

  -- Clipboard
  { key = "c", mods = "CTRL|SHIFT", action = act.CopyTo("Clipboard") },
  { key = "v", mods = "CTRL|SHIFT", action = act.PasteFrom("Clipboard") },

  -- Font size
  { key = "=", mods = "CTRL", action = act.IncreaseFontSize },
  { key = "-", mods = "CTRL", action = act.DecreaseFontSize },
  { key = "0", mods = "CTRL", action = act.ResetFontSize },
}

-- ─── Performance ──────────────────────────────────────────────────────────────
config.max_fps = 120
config.animation_fps = 60

return config
