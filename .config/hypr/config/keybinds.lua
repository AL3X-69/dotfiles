local mainMod = _G.mainMod or "SUPER"
local terminal = _G.terminal or "kitty"

local function get_hostname()
    local f, err = io.open("/etc/hostname", "r")
    if not f then
        hl.notification.create({text = "cannot read hostname, err = " .. err, timeout = 10000, icon = "err"})
        return ""
    end
    local hostname = f:read("*l") or ""
    f:close()
    hostname = string.gsub(hostname, "%s+", "")
    return hostname
end

local backupMod = get_hostname() == "alpha" and "ALT" or mainMod

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(mainMod .. " + SHIFT + CTRL + Left", hl.dsp.window.move(hl.get_active_window().floating and { x = -30, y = 0 } or { direction = "l" }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + CTRL + Right", hl.dsp.window.move(hl.get_active_window().floating and { x = 30, y = 0 } or { direction = "r" }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + CTRL + Up", hl.dsp.window.move(hl.get_active_window().floating and { x = 0, y = -30 } or { direction = "u" }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + CTRL + Down", hl.dsp.window.move(hl.get_active_window().floating and { x = 0, y = 30 } or { direction = "d" }), { repeating = true })

hl.bind(mainMod .. " + Left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + Right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + Up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + Down", hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind("ALT + F4", hl.dsp.window.kill())
hl.bind(mainMod .. " + Delete", hl.dsp.exit())
hl.bind(mainMod .. " + ALT + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.float({ action = "toggle" }))

hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("serpantinum brightness lower"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("serpantinum brightness raise"), { locked = true })

hl.bind("Print", hl.dsp.exec_cmd("serpantinum screenshot"), { locked = true })
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("serpantinum screenshot --edit"), { locked = true })
hl.bind("SUPER + Print", hl.dsp.exec_cmd("serpantinum screenshot --full"), { locked = true })
hl.bind("SUPER + SHIFT + Print", hl.dsp.exec_cmd("serpantinum screenshot --full --edit"), { locked = true })

hl.bind("XF86PowerOff", hl.dsp.exec_cmd("serpantinum lock"), { locked = true })
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("serpantinum lock"), { repeating = true, locked = true })

hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("serpantinum volume mic-toggle"), { locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("serpantinum volume mute-toggle"), { locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("serpantinum volume lower"), { repeating = true, locked = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("serpantinum volume raise"), { repeating = true, locked = true })

hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("firefox-developer-edition"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("ski"))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))

hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("serpantinum reload"))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("serpantinum msg toggle clipboard"))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("serpantinum msg toggle launcher"))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("serpantinum msg toggle music"))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("serpantinum msg toggle system"))
hl.bind(backupMod .. " + W", hl.dsp.exec_cmd("serpantinum msg toggle wallpaper"))
hl.bind(mainMod .. " + TWOSUPERIOR", hl.dsp.exec_cmd("serpantinum msg toggle calendar"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("serpantinum msg toggle network"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("serpantinum msg toggle volume"))
hl.bind(mainMod .. " + H", hl.dsp.exec_cmd("serpantinum msg toggle settings"))
hl.bind(mainMod .. " + COMMA", hl.dsp.exec_cmd("serpantinum msg bar autohide"))

hl.bind(mainMod .. " + Semicolon", hl.dsp.exec_cmd("flatpak run it.mijorus.smile"))
hl.bind(mainMod .. " + ALT + P", hl.dsp.exec_cmd("hyprpicker -an"))

local azerty_keys = {"AMPERSAND", "EACUTE", "QUOTEDBL", "APOSTROPHE", "PARENLEFT", "MINUS", "EGRAVE", "UNDERSCORE", "CCEDILLA", "AGRAVE"}

for i = 1, 10 do
  local ws = tostring(i)
  local key = azerty_keys[i]
  hl.bind(mainMod .. " + " .. key, hl.dsp.exec_cmd("serpantinum msg workspace " .. ws))
  hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.exec_cmd("serpantinum msg workspace " .. ws .. " move"))
end

local function focus_r(offset, move)
    local r = hl.get_active_workspace().id
    hl.dispatch(hl.dsp.exec_cmd("serpantinum msg workspace " .. r + offset .. (move and " move" or "")))
end

hl.bind(mainMod .. " + CTRL + ALT + Right", function() focus_r(1, true) end)
hl.bind(mainMod .. " + CTRL + ALT + Left", function() focus_r(-1, true) end)
hl.bind(mainMod .. " + CTRL + Right", function() focus_r(1, false) end)
hl.bind(mainMod .. " + CTRL + Left", function() focus_r(-1, false) end)
hl.bind(mainMod .. " + CTRL + Down", hl.dsp.focus({workspace = "empty"}))
hl.bind(backupMod .. " + S", hl.dsp.focus({workspace = "special"}))
hl.bind(backupMod .. " + SHIFT + S", hl.dsp.window.move({workspace = "special"}))
