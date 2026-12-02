-- ==================================================
--  KoolDots (2026)
--  Project URL: https://github.com/LinuxBeginnings
--  License: GNU GPLv3
--  SPDX-License-Identifier: GPL-3.0-or-later
-- ==================================================
-- User settings overrides template.
-- Add your personal hl.config(...) values here.

-- Example:
-- hl.config({
--   general = {
--     gaps_in = 4,
--     gaps_out = 8,
--     border_size = 1,
--   },
-- })
--

-- Disable cursor being centered when swap workspaces
--
-- hl.config({
-- 	cursor = {
-- 		no_warps = true,
-- 		warp_on_change_workspace = 0,
-- 	},
-- })

hl.config({
  general = {
    -- When there is no window in the current direction, stop at the original position and do not jump to other windows。
    no_focus_fallback = true,
  },
  misc = {
    render_unfocused_fps = 5,
    enable_anr_dialog = false,
  },
  render = {
    cm_auto_hdr = 0,
  },
  binds = {
    -- 0：Priority reference to recent focus history
    -- 1：Prioritize selecting windows with longer shared edges with the current window
    focus_preferred_method = 1,

    -- When using multiple monitors, should we continue switching to the adjacent monitor after reaching the edge.
    -- Set false if you only want to navigate within the current display.
    window_direction_monitor_fallback = false,
  },
})


hl.config({
  input = {
    kb_layout = "us",
    kb_variant = "",
    kb_model = "pc105+inet",
    kb_options = "",
    kb_rules = "",
    repeat_rate = 50,
    repeat_delay = 300,
    sensitivity = 0,
    numlock_by_default = true,
    left_handed = false,
    follow_mouse = 1,
    float_switch_override_focus = false,
    touchpad = {
      disable_while_typing = true,
      natural_scroll = true,
      clickfinger_behavior = false,
      middle_button_emulation = false,
      tap_to_click = true,
      drag_lock = false,
    },
    touchdevice = {
      enabled = true,
    },
    tablet = {
      transform = 0,
      left_handed = 0,
    },
  },
})
