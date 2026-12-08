-- Scaling for XWayland apps (Steam), kept out of Omarchy's config files.
-- Required from hyprland.lua after default.hypr.toggles: Omarchy's
-- monitor-settings (loaded by toggles) sets GDK_SCALE to the rounded panel
-- scale both at load and on hyprland.start, and this must run after it.
--
-- XWayland apps get no fractional scaling with force_zero_scaling, and
-- GDK_SCALE only takes integers. Keep GDK_SCALE at 1 and scale them via
-- Xft.dpi instead. Values are also exported to systemd/dbus, so apps started
-- from the launcher see them.

local function export(name, value)
  hl.env(name, value)
  hl.exec_cmd(string.format("dbus-update-activation-environment --systemd %s=%s", name, value))
end

local function pin_gdk_scale()
  export("GDK_SCALE", "1")
end

-- Xft.dpi = 96 * scale. XWayland has a single DPI, so with several monitors
-- the smallest scale wins. Rerun on reload to follow hyprdynamicmonitors profiles.
--
-- Steam's own "match monitor" scaling guesses wrong on first launch, and with
-- it off Steam ignores Xft.dpi, so force its scale to the same value.
local function set_xft_dpi()
  local scale
  for _, monitor in ipairs(hl.get_monitors()) do
    scale = math.min(scale or monitor.scale, monitor.scale)
  end
  if scale then
    hl.exec_cmd(string.format("echo 'Xft.dpi: %d' | xrdb -merge", math.floor(scale * 96 + 0.5)))
    export("STEAM_FORCE_DESKTOPUI_SCALING", string.format("%.2f", scale))
  end
end

pin_gdk_scale()
hl.on("hyprland.start", pin_gdk_scale)
hl.on("hyprland.start", set_xft_dpi)
hl.on("config.reloaded", set_xft_dpi)
