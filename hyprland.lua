-- La Maison Light: the window borders Omarchy would generate, and solid windows.
-- Omarchy makes terminals and a few apps slightly see-through, which lets the
-- desktop show through the paper. This keeps them solid. Your own looknfeel.lua
-- and the Glassy toggle load after the theme, so they still win.
-- Omarchy only loads this from a theme folder you made or linked yourself:
-- `omarchy theme install` leaves out .lua files.
local active_border_color = "rgba(b85a08ff)"
local inactive_border_color = "rgba(1b1b1f66)"

hl.config({
  general = {
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },
})

o.window({ tag = "transparent-window" }, { opacity = "1 1" })
