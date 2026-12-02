-- ==================================================
--  KoolDots (2026)
--  Project URL: https://github.com/LinuxBeginnings
--  License: GNU GPLv3
--  SPDX-License-Identifier: GPL-3.0-or-later
-- ==================================================

-- User window rule overrides (auto-generated).
-- Add your own rules with apply_window_rule({...})
-- Example:
-- apply_window_rule({
--   name = "My Float Rule",
--   match = { class = "^pavucontrol$" },
--   float = true,
--   center = true,
-- })

local user_window_rules_helper = nil
do
  local source = (debug.getinfo(1, "S") or {}).source or ""
  local source_path = source:match("^@(.+)$")
  local source_dir = source_path and source_path:match("^(.*)/[^/]+$") or nil
  local home = os.getenv("HOME") or ""
  local candidate_paths = {
    source_dir and (source_dir .. "/../lua/user_window_rules_helper.lua") or nil,
    home ~= "" and (home .. "/.config/hypr/lua/user_window_rules_helper.lua") or nil,
    home ~= "" and (home .. "/.config/hypr/user_window_rules_helper.lua") or nil,
  }

  local tried_paths = {}
  for _, helper_path in ipairs(candidate_paths) do
    if helper_path then
      table.insert(tried_paths, helper_path)
      local f = io.open(helper_path, "r")
      if f then
        f:close()
        local loaded_ok, loaded_helpers = pcall(dofile, helper_path)
        if loaded_ok and type(loaded_helpers) == "table" and loaded_helpers.apply_window_rule then
          user_window_rules_helper = loaded_helpers
          break
        end
      end
    end
  end

  if not user_window_rules_helper then
    error("Failed to load user_window_rules_helper.lua from: " .. table.concat(tried_paths, ", "))
  end
end
local apply_window_rule = user_window_rules_helper.apply_window_rule

-- Converted from WindowRules.conf
apply_window_rule({
  name = "user-window-windowrule-001",
  match = {
    class = "^(R_x11)$",
  },
  tag = "+viewer",
})

apply_window_rule({
  name = "user-window-windowrule-002",
  match = {
    class = "^(clash-verge)$",
  },
  tag = "+browser",
})

apply_window_rule({
  name = "user-window-windowrule-003",
  match = {
    class = "^(clash-verge)$",
  },
  tag = "+config",
})

apply_window_rule({
  name = "user-window-windowrule-004",
  match = {
    class = "^(neovide)$",
  },
  tag = "+terminal",
})

apply_window_rule({
  name = "user-window-windowrule-005",
  match = {
    title = "^(NetEase Cloud Music Gtk4)$",
  },
  tag = "+config",
})

apply_window_rule({
  name = "user-window-windowrule-006",
  match = {
    class = "^(nuclear-music-player)$",
  },
  tag = "+config",
})

apply_window_rule({
  name = "user-window-windowrule-007",
  match = {
    class = "^(VutronMusic)$",
  },
  tag = "+config",
})

apply_window_rule({
  name = "user-window-windowrule-008",
  match = {
    class = "^(qqmusic)$",
  },
  tag = "+config",
})

apply_window_rule({
  name = "user-window-windowrule-009",
  match = {
    class = "^(listen1)$",
  },
  tag = "+config",
})

apply_window_rule({
  name = "user-window-windowrule-010",
  match = {
    class = "^(org.qbittorrent.qBittorrent)$",
  },
  tag = "+config",
})

apply_window_rule({
  name = "user-window-windowrule-011",
  match = {
    class = "^(steam_proton)$",
  },
  tag = "+games",
})

apply_window_rule({
  name = "user-window-windowrule-012",
  match = {
    class = "^(wemeetapp)$",
  },
  tag = "+enter",
})

apply_window_rule({
  name = "user-window-windowrule-013",
  match = {
    class = "^(mpv)$",
  },
  tag = "+enter",
})

apply_window_rule({
  name = "user-window-windowrule-014",
  match = {
    class = "^(Kodi)$",
  },
  tag = "+enter",
})

apply_window_rule({
  name = "user-window-windowrule-015",
  match = {
    class = "^(wechat)$",
  },
  tag = "+config",
})

apply_window_rule({
  name = "user-window-windowrule-016",
  match = {
    tag = "browser",
  },
  workspace = 2,
})

apply_window_rule({
  name = "user-window-windowrule-017",
  match = {
    tag = "config",
  },
  workspace = "special",
})

apply_window_rule({
  name = "user-window-windowrule-018",
  match = {
    tag = "enter",
  },
  workspace = 3,
})

apply_window_rule({
  name = "user-window-windowrule-019",
  match = {
    tag = "terminal",
  },
  opacity = "0.9 0.7",
})

apply_window_rule({
  name = "user-window-windowrule-020",
  match = {
    tag = "viewer",
  },
  opacity = "1 1",
})

apply_window_rule({
  name = "xwayland-video-bridge-fixes",
  match = {
    class = "xwaylandvideobridge",
  },
  no_initial_focus = true,
  no_focus = true,
  no_anim = true,
  no_blur = true,
  max_size = "1 1",
  opacity = 0.0,
})

apply_window_rule({
  name = "user-window-windowrule-021",
  match = {
    class = "^(Xephyr)$",
  },
  float = true,
  size = "1280 720",
  center = true,
})
