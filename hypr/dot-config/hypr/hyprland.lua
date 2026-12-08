-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
_G.omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
require("default.hypr.omarchy")

-- Put your personal overrides in these files. They're loaded after Omarchy's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })

-- Pin GDK_SCALE to 1.
-- XWayland apps (Steam) get no fractional scaling with force_zero_scaling, and
-- GDK_SCALE only takes integers. Keep it at 1 and let them scale via Xft.dpi.
-- Must come after toggles: Omarchy's monitor-settings sets GDK_SCALE to the
-- rounded panel scale both at load and on hyprland.start.
local function pin_gdk_scale()
  hl.env("GDK_SCALE", "1")
  hl.exec_cmd("dbus-update-activation-environment --systemd GDK_SCALE=1")
end
pin_gdk_scale()
hl.on("hyprland.start", pin_gdk_scale)
