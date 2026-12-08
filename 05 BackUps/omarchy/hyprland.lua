-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false
--
-- Disable Omarchy's default touchpad gestures. Add your own in hypr/input.lua.
-- omarchy_default_gestures = false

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
require("hypr.envs")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })

-- Make OrrClockLinux float on laptop monitor, fixed size, pinned to right edge
o.window({ title = "Adhan" }, { float = true, monitor = 1, size = "346 483", move = "1574 180" })

-- Calculator: floating, pinned to left edge on laptop monitor
o.window({ class = "^omacalc$" }, { float = true, monitor = 1, size = "617 479", move = "0 180" })

-- ESMAÜL HÜSNA: floating, pinned to left edge on laptop monitor
o.window({ class = "^chrome-orrstudio\\.github\\.io__Esmalar-Default$" }, { float = true, monitor = 1, size = "289 479", move = "0 180" })

-- ============================================================
-- Все остальные приложения — на весь экран на своих мониторах.
-- Бар остаётся видимым.
-- ============================================================

-- --- Монитор 0: HDMI-A-1 ---
o.window({ class = "^chrome-web.whatsapp.com__-Default$" }, { monitor = 0, workspace = "21", float = false, ["hyprbars:no_bar"] = false })  -- WhatsApp
o.window({ class = "^chrome-web.telegram.org__z-Default$" }, { monitor = 0, workspace = "22", float = false, ["hyprbars:no_bar"] = false })  -- Telegram
o.window({ class = "^net.jami.Jami$" },                     { monitor = 0, workspace = "23", float = false, ["hyprbars:no_bar"] = false })  -- Jami
o.window({ class = "^qtpass$" },                            { monitor = 0, workspace = "24", float = false, ["hyprbars:no_bar"] = false })  -- QtPass

-- --- Монитор 2: DP-2 ---
o.window({ class = "^org.omarchy.agent$" },                 { monitor = 2, workspace = "1", float = false, ["hyprbars:no_bar"] = false })  -- OpenCode
o.window({ class = "^GitHub Desktop$" },                    { monitor = 2, workspace = "2", float = false, ["hyprbars:no_bar"] = false })  -- GitHub Desktop
o.window({ class = "^helium$" },                            { monitor = 2, workspace = "3", float = false, ["hyprbars:no_bar"] = false })  -- Helium
o.window({ class = "^google-chrome$" },                     { monitor = 2, workspace = "4", float = false, ["hyprbars:no_bar"] = false })  -- Google Chrome
o.window({ class = "^org.gnome.Nautilus$" },                { monitor = 2, workspace = "5", float = false, ["hyprbars:no_bar"] = false })  -- Nautilus
o.window({ class = "^folio$" },                             { monitor = 2, workspace = "6", float = false, ["hyprbars:no_bar"] = false })  -- Folio
o.window({ class = "^org.gnome.gedit$" },                   { monitor = 2, workspace = "7", float = false, ["hyprbars:no_bar"] = false })  -- G-Edit
o.window({ class = "^foot$" },                              { monitor = 2, workspace = "8", float = false, ["hyprbars:no_bar"] = false })  -- Терминал
o.window({ class = "^org\\.omarchy\\.herdr$" },              { monitor = 2, workspace = "9", float = false, ["hyprbars:no_bar"] = false })  -- Herdr
o.window({ class = "^org\\.localsend\\.localsend_app$" },   { monitor = 2, workspace = "10", float = false, ["hyprbars:no_bar"] = false })  -- Local Send

-- Разворачивать все окна на мониторах 0 и 2 через maximized (бар остаётся видимым)
hl.on("window.open", function(window)
  if window.monitor and (window.monitor.id == 0 or window.monitor.id == 2) then
    hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized", action = "set", window = "address:" .. window.address }))
  end
end)
