-- ==================================================
--  KoolDots (2026)
--  Project URL: https://github.com/LinuxBeginnings
--  License: GNU GPLv3
--  SPDX-License-Identifier: GPL-3.0-or-later
-- ==================================================

-- User keybind overrides (auto-generated).
-- Add keybinds with bind("MODS", "KEY", fn, opts).
-- Example:
-- bind("SUPER", "Z", exec_cmd("ghostty"), { description = "Launch ghostty" })
-- Helper functions live in ${XDG_CONFIG_HOME:-$HOME/.config}/hypr/lua/user_keybinds_helper.lua so they can be updated separately.
local user_keybinds_helper = nil
do
  local source = (debug.getinfo(1, "S") or {}).source or ""
  local source_path = source:match("^@(.+)$")
  local source_dir = source_path and source_path:match("^(.*)/[^/]+$") or nil
  local home = os.getenv("HOME") or ""
  local candidate_paths = {
    source_dir and (source_dir .. "/../lua/user_keybinds_helper.lua") or nil,
    home ~= "" and (home .. "/.config/hypr/lua/user_keybinds_helper.lua") or nil,
    home ~= "" and (home .. "/.config/hypr/user_keybinds_helper.lua") or nil,
  }

  local tried_paths = {}
  for _, helper_path in ipairs(candidate_paths) do
    if helper_path then
      table.insert(tried_paths, helper_path)
      local f = io.open(helper_path, "r")
      if f then
        f:close()
        local loaded_ok, loaded_helpers = pcall(dofile, helper_path)
        if loaded_ok and type(loaded_helpers) == "table" and loaded_helpers.bind then
          user_keybinds_helper = loaded_helpers
          break
        end
      end
    end
  end

  if not user_keybinds_helper then
    error("Failed to load user_keybinds_helper.lua from: " .. table.concat(tried_paths, ", "))
  end
end
local exec_cmd = user_keybinds_helper.exec_cmd
local dispatch = user_keybinds_helper.dispatch
local bind = user_keybinds_helper.bind
local unbind = user_keybinds_helper.unbind


-- Converted from UserKeybinds.conf
unbind("SUPER", "T")
unbind("SUPER", "S")
bind("SUPER", "T", exec_cmd("$HOME/.vim/others/neovide_terminal.sh"), { description = "neovide terminal" })
bind("SUPER", "m", dispatch("fullscreen", "1"), { description = "maximize window" })


unbind("SUPER SHIFT", "h")
unbind("SUPER SHIFT", "l")
unbind("SUPER SHIFT", "K")
unbind("SUPER SHIFT", "j")

bind(
  "SUPER SHIFT",
  "h",
  hl.dsp.window.resize({
    x = -50,
    y = 0,
    relative = true,
  }),
  {
    description = "Resize left (-50)",
    repeating = true,
  }
)

bind(
  "SUPER SHIFT",
  "l",
  hl.dsp.window.resize({
    x = 50,
    y = 0,
    relative = true,
  }),
  {
    description = "Resize right (+50)",
    repeating = true,
  }
)

bind(
  "SUPER SHIFT",
  "k",
  hl.dsp.window.resize({
    x = 0,
    y = -50,
    relative = true,
  }),
  {
    description = "Resize up (-50)",
    repeating = true,
  }
)

bind(
  "SUPER SHIFT",
  "j",
  hl.dsp.window.resize({
    x = 0,
    y = 50,
    relative = true,
  }),
  {
    description = "Resize down (+50)",
    repeating = true,
  }
)

unbind("SUPER CTRL", "j")
unbind("SUPER CTRL", "k")
unbind("SUPER CTRL", "l")
unbind("SUPER CTRL", "h")
bind("SUPER CTRL", "h", dispatch("movewindow", "l"), { description = "move window left" })
bind("SUPER CTRL", "l", dispatch("movewindow", "r"), { description = "move window right" })
bind("SUPER CTRL", "k", dispatch("movewindow", "u"), { description = "move window up" })
bind("SUPER CTRL", "j", dispatch("movewindow", "d"), { description = "move window down" })
unbind("SUPER", "U")
bind(
  "SUPER",
  "U",
  hl.dsp.workspace.toggle_special(""),
  { description = "Toggle special workspace" }
)

unbind("SUPER", "code:10")
unbind("SUPER", "code:11")
unbind("SUPER", "code:12")
unbind("SUPER", "code:13")
unbind("SUPER", "code:14")
unbind("SUPER", "code:15")
bind("SUPER", "code:10", exec_cmd("~/.vim/others/ws.sh 1"))
bind("SUPER", "code:11", exec_cmd("~/.vim/others/ws.sh 2"))
bind("SUPER", "code:12", exec_cmd("~/.vim/others/ws.sh 3"))
bind("SUPER", "code:13", exec_cmd("~/.vim/others/ws.sh 4"))
bind("SUPER", "code:14", exec_cmd("~/.vim/others/ws.sh 5"))
bind("SUPER", "code:15", exec_cmd("~/.vim/others/ws.sh 6"))
unbind("SUPER", "H")
unbind("ALT", "tab")
unbind("ALT", "tab")
unbind("CTRL ALT", "P")
unbind("SUPER", "B")
bind("SUPER", "B", exec_cmd("google-chrome-stable --proxy-server=\"http://127.0.0.1:7897\""))
bind("SUPER", "s", exec_cmd("~/.vim/others/screenshot_md.sh"))
bind("SUPER", "o", exec_cmd("~/.vim/others/hyprctl_opacity.sh"))

-- hl.bind(
--   "SUPER + SHIFT + V",
--   hl.dsp.exec_cmd("~/.local/bin/fcitx-paste-chunks"),
--   { release = true }
-- )


unbind("SUPER", "C")
unbind("SUPER ALT", "L")
bind("SUPER", "C", exec_cmd("$HOME/.config/hypr/scripts/ChangeLayout.sh toggle"), { description = "Toggle layouts" })

-- ============================================================
-- Vim Intelligent Window Navigation
--
-- H / K: Prioritize left and up; When there are no candidates, switch to the previous window
-- J / L: Prioritize going down and to the right; Switch to the next window when there are no candidates
-- ============================================================

local function active_window_token()
  local window = hl.get_active_window()

  if window == nil then
    return nil
  end

  -- Address is the most stable and intuitive window identifier.
  -- In extreme cases, if there is no address, the object itself will be returned.
  return window.address or window
end

local function cycle_window(forward)
  local before = active_window_token()

  if before == nil then
    return
  end

  -- First use regular cycle'next, while allowing normal handling of tiled and floating windows.
  hl.dispatch(
    hl.dsp.window.cycle_next({
      next = forward,
    })
  )

  -- In Monocle and other layouts, regular cycle'next may not handle hidden tiled windows.
  -- If the focus has not changed, explicitly request to loop and tile the window.
  if active_window_token() == before then
    hl.dispatch(
      hl.dsp.window.cycle_next({
        next = forward,
        tiled = true,
      })
    )
  end
end

local function smart_focus(direction, forward)
  return function()
    local before = active_window_token()

    if before == nil then
      return
    end

    -- First priority: Move the focus according to the geometric direction of the screen.
    hl.dispatch(
      hl.dsp.focus({
        direction = direction,
      })
    )

    -- The change in focus indicates the presence of a window in that direction, and the task is completed.
    if active_window_token() ~= before then
      return
    end

    -- There are no candidate windows in this direction, return to the sequential loop.
    cycle_window(forward)
  end
end

-- After loading all the system shortcuts of KooL, overwrite them,
-- Avoid the hl.unbind loading race of SUPER+H.
hl.timer(
  function()
    local bindings = {
      {
        key = "H",
        direction = "left",
        forward = false,
        description = "Focus left, otherwise cycle previous",
      },
      {
        key = "j",
        direction = "down",
        forward = true,
        description = "Focus down, otherwise cycle next",
      },
      {
        key = "k",
        direction = "up",
        forward = false,
        description = "Focus up, otherwise cycle previous",
      },
      {
        key = "l",
        direction = "right",
        forward = true,
        description = "Focus right, otherwise cycle next",
      },
    }

    for _, binding in ipairs(bindings) do
      local chord = "SUPER + " .. binding.key

      -- Only execute one unbind form to avoid duplicate unbinding issues with KooL helpers.
      pcall(hl.unbind, chord)

      hl.bind(
        chord,
        smart_focus(binding.direction, binding.forward),
        {
          description = binding.description,
          repeating = true,
        }
      )
    end
  end,
  {
    timeout = 100,
    type = "oneshot",
  }
)



-- =============================================================================
-- DISPLAY LAYOUTS
-- =============================================================================
-- SUPER+ALT+D opens the layout menu for the monitor set in front of you.
-- SUPER+ALT+W applies a layout named Work directly, which is also the fallback
-- for when rofi will not start. Both combos were free: SUPER+ALT+H and
-- SUPER+ALT+P are taken by "horizontal scroll right" and the KB-passthrough
-- submap.
bind(
  "SUPER ALT",
  "D",
  exec_cmd("$HOME/.config/hypr/scripts/DisplayProfileMenu.sh"),
  { description = "Display layouts: menu for this monitor set" }
)
bind(
  "SUPER ALT",
  "W",
  -- A bare layout name is the controller's "apply this layout" verb, passed
  -- after -- so a name that looks like an option stays data. Create a layout
  -- called Work (menu -> Edit parameters) and this key applies it.
  exec_cmd("$HOME/.config/hypr/scripts/DisplayProfile.sh -- Work"),
  { description = "Display layouts: apply the layout named Work" }
)
