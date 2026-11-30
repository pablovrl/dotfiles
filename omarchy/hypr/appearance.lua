-- Opaque windows, with small gaps between windows and around the workspace.
hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 5,
  },
  decoration = {
    active_opacity = 1,
    inactive_opacity = 1,
    fullscreen_opacity = 1,
  },
})

o.window(".*", { opacity = "1 override 1 override" })
