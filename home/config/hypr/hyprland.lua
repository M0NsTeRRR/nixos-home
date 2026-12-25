-----------------------------
---- ENVIRONMENT VARIABLES --
-----------------------------
hl.env("SSH_AUTH_SOCK", os.getenv("XDG_RUNTIME_DIR") .. "/ssh-agent")

-----------------------
---- AUTOSTART --------
-----------------------
hl.on("hyprland.start", function()
  hl.exec_cmd("noctalia")
  hl.exec_cmd("discord", { workspace = 9 })
  hl.exec_cmd("keepassxc", { workspace = 9 })
  hl.exec_cmd("firefox", { workspace = 0 })
end)

-----------------------
---- ECOSYSTEM --------
-----------------------
hl.config({
  ecosystem = {
    no_update_news = true,
    no_donation_nag = true,
  },
})

-----------------------
---- LOOK & FEEL ------
-----------------------
hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 20,
    border_size = 2,
    col = {
      active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
      inactive_border = "rgba(595959aa)",
    },
    resize_on_border = true,
    allow_tearing = false,
    layout = "dwindle",
  },

  decoration = {
    rounding = 10,
    active_opacity = 1.0,
    inactive_opacity = 1.0,
    shadow = {
      enabled = true,
      range = 4,
      render_power = 3,
      color = "rgba(1a1a1aee)",
    },
    blur = {
      enabled = true,
      size = 3,
      passes = 1,
      vibrancy = 0.1696,
    },
  },

  animations = {
    enabled = true,
  },
})

hl.curve("myBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })

hl.animation({ leaf = "windows",    enabled = true, speed = 7,  bezier = "myBezier" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 7,  bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border",     enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "fade",       enabled = true, speed = 7,  bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 6,  bezier = "default" })

hl.config({
  dwindle = {
    force_split = 2,
    preserve_split = true,
  },
})

-----------------------
---- INPUT ------------
-----------------------
hl.config({
  input = {
    kb_layout = "fr",
    kb_variant = "oss_latin9",
    numlock_by_default = true,
    follow_mouse = 1,
    sensitivity = 0,
    touchpad = {
      natural_scroll = false,
      tap_and_drag = true,
    },
  },
})

hl.device({
  name = "mouse",
  sensitivity = -0.5,
})

-----------------------
---- KEYBINDINGS ------
-----------------------
local mainMod = "SUPER"

-- push to mute for game
for _, button in ipairs({ "mouse:275", "mouse:276" }) do
  hl.bind(button, hl.dsp.exec_cmd("discord-mute 1"), { non_consuming = true })
  hl.bind(button, hl.dsp.exec_cmd("discord-mute 0"), { release = true, non_consuming = true })
end

hl.bind("XF86AudioRaiseVolume",   hl.dsp.exec_cmd("noctalia msg volume-up"),   { locked = true })
hl.bind("XF86AudioLowerVolume",   hl.dsp.exec_cmd("noctalia msg volume-down"), { locked = true })
hl.bind("XF86AudioMute",          hl.dsp.exec_cmd("noctalia msg volume-mute"), { locked = true })
hl.bind("XF86AudioMicMute",       hl.dsp.exec_cmd("noctalia msg mic-mute"),    { locked = true })
hl.bind("XF86MonBrightnessDown",  hl.dsp.exec_cmd("noctalia msg brightness-down"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",    hl.dsp.exec_cmd("noctalia msg brightness-up"),   { locked = true, repeating = true })
hl.bind("XF86Display",            hl.dsp.exec_cmd("noctalia msg panel-toggle control-center monitor"))
hl.bind("XF86WLAN",               hl.dsp.exec_cmd("noctalia msg wifi-toggle"), { locked = true })
hl.bind("XF86NotificationCenter", hl.dsp.exec_cmd("noctalia msg panel-toggle control-center notifications"))
hl.bind("XF86AudioPlay",          hl.dsp.exec_cmd("noctalia msg media toggle"),   { locked = true })
hl.bind("XF86AudioNext",          hl.dsp.exec_cmd("noctalia msg media next"),     { locked = true })
hl.bind("XF86AudioPrev",          hl.dsp.exec_cmd("noctalia msg media previous"), { locked = true })
hl.bind("PRINT",                  hl.dsp.exec_cmd("hyprshot -m region -o " .. os.getenv("HOME") .. "/Pictures"))

hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("luciole"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + K", hl.dsp.window.kill())
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("noctalia msg session lock"))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("ghostty"))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"))

hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))

hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("1"))

hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:special" }))

hl.bind(mainMod .. " + ampersand",  hl.dsp.focus({ workspace = 1 }))
hl.bind(mainMod .. " + eacute",     hl.dsp.focus({ workspace = 2 }))
hl.bind(mainMod .. " + quotedbl",   hl.dsp.focus({ workspace = 3 }))
hl.bind(mainMod .. " + apostrophe", hl.dsp.focus({ workspace = 4 }))
hl.bind(mainMod .. " + parenleft",  hl.dsp.focus({ workspace = 5 }))
hl.bind(mainMod .. " + minus",      hl.dsp.focus({ workspace = 6 }))
hl.bind(mainMod .. " + egrave",     hl.dsp.focus({ workspace = 7 }))
hl.bind(mainMod .. " + underscore", hl.dsp.focus({ workspace = 8 }))
hl.bind(mainMod .. " + ccedilla",   hl.dsp.focus({ workspace = 9 }))
hl.bind(mainMod .. " + agrave",     hl.dsp.focus({ workspace = 0 }))

hl.bind(mainMod .. " + SHIFT + ampersand",  hl.dsp.window.move({ workspace = 1 }))
hl.bind(mainMod .. " + SHIFT + eacute",     hl.dsp.window.move({ workspace = 2 }))
hl.bind(mainMod .. " + SHIFT + quotedbl",   hl.dsp.window.move({ workspace = 3 }))
hl.bind(mainMod .. " + SHIFT + apostrophe", hl.dsp.window.move({ workspace = 4 }))
hl.bind(mainMod .. " + SHIFT + parenleft",  hl.dsp.window.move({ workspace = 5 }))
hl.bind(mainMod .. " + SHIFT + minus",      hl.dsp.window.move({ workspace = 6 }))
hl.bind(mainMod .. " + SHIFT + egrave",     hl.dsp.window.move({ workspace = 7 }))
hl.bind(mainMod .. " + SHIFT + underscore", hl.dsp.window.move({ workspace = 8 }))
hl.bind(mainMod .. " + SHIFT + ccedilla",   hl.dsp.window.move({ workspace = 9 }))
hl.bind(mainMod .. " + SHIFT + agrave",     hl.dsp.window.move({ workspace = 10 }))

hl.bind(mainMod .. " + tab", hl.dsp.focus({ workspace = "e+1" }))

hl.bind("switch:on:Lid Switch",  hl.dsp.exec_cmd("hyprctl dispatch dpms off"), { locked = true })
hl.bind("switch:off:Lid Switch", hl.dsp.exec_cmd("hyprctl dispatch dpms on"),  { locked = true })

-----------------------
---- WINDOW RULES -----
-----------------------
hl.window_rule({
  name = "suppress-maximize-events",
  match = { class = ".*" },
  suppress_event = "maximize",
})
