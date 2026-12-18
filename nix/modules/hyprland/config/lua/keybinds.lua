---@module 'hl'

local mainMod = "SUPER"

local headphones = "88:0E:85:51:1D:B4"

-- fn + key

hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0%"), { locked = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })

hl.bind(mainMod .. " + " .. "Left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + " .. "Right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + " .. "Up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + " .. "Down", hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + " .. "mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + " .. "mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(mainMod .. " + " .. "Q", hl.dsp.window.close())
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "Left", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "Right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "Up", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "Down", hl.dsp.window.move({ direction = "down" }))

hl.bind(mainMod .. " + " .. "Return", hl.dsp.exec_cmd("ghostty -e tmux -u new-session -A -s general"))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "Return", hl.dsp.exec_cmd("ghostty -e fish"))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "Q", hl.dsp.window.close())

hl.bind(mainMod .. " + " .. "v", hl.dsp.window.float())
hl.bind(mainMod .. " + " .. "P", hl.dsp.window.pseudo())

-- dwindle

hl.bind(mainMod .. " + " .. "F", hl.dsp.window.fullscreen())

-- Toggle fullscreen

hl.bind(mainMod .. " + " .. "M", hl.dsp.window.fullscreen({ mode = 1 }))

-- Toggle maximize

-- workspace stuff

hl.bind(mainMod .. " + " .. 1, hl.dsp.focus({ workspace = 1 }))
hl.bind(mainMod .. " + " .. 2, hl.dsp.focus({ workspace = 2 }))
hl.bind(mainMod .. " + " .. 3, hl.dsp.focus({ workspace = 3 }))
hl.bind(mainMod .. " + " .. 4, hl.dsp.focus({ workspace = 4 }))
hl.bind(mainMod .. " + " .. 5, hl.dsp.focus({ workspace = 5 }))
hl.bind(mainMod .. " + " .. 6, hl.dsp.focus({ workspace = 6 }))
hl.bind(mainMod .. " + " .. 7, hl.dsp.focus({ workspace = 7 }))
hl.bind(mainMod .. " + " .. 8, hl.dsp.focus({ workspace = 8 }))
hl.bind(mainMod .. " + " .. 9, hl.dsp.focus({ workspace = 9 }))
hl.bind(mainMod .. " + " .. 0, hl.dsp.focus({ workspace = 10 }))

hl.bind(mainMod .. " + " .. "CTRL" .. " + " .. "Right", hl.dsp.focus({ workspace = "+1" }))
hl.bind(mainMod .. " + " .. "CTRL" .. " + " .. "Left", hl.dsp.focus({ workspace = -1 }))

hl.bind(mainMod .. " + " .. "S", hl.dsp.workspace.toggle_special("magic"))

hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 1, hl.dsp.window.move({ workspace = 1 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 2, hl.dsp.window.move({ workspace = 2 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 3, hl.dsp.window.move({ workspace = 3 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 4, hl.dsp.window.move({ workspace = 4 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 5, hl.dsp.window.move({ workspace = 5 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 6, hl.dsp.window.move({ workspace = 6 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 7, hl.dsp.window.move({ workspace = 7 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 8, hl.dsp.window.move({ workspace = 8 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 9, hl.dsp.window.move({ workspace = 9 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 0, hl.dsp.window.move({ workspace = 10 }))

hl.bind(mainMod .. " + " .. "CTRL" .. " + " .. "S", hl.dsp.window.move({ workspace = "special" , follow = false}))
hl.bind(mainMod .. " + " .. "CTRL+SHIFT" .. " + " .. "Up", hl.dsp.workspace.move({ monitor = "u" }))
hl.bind(mainMod .. " + " .. "CTRL+SHIFT" .. " + " .. "Down", hl.dsp.workspace.move({ monitor = "d" }))

-- applications

hl.bind(mainMod .. " + " .. "D", hl.dsp.exec_cmd("echo 1 > ~/.config/findex/toggle_file"))
hl.bind(mainMod .. " + " .. "E", hl.dsp.exec_cmd("ghostty -e 'yazi'"))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "S", hl.dsp.exec_cmd("hyprshot --clipboard-only -z -m region"))
hl.bind(mainMod .. " + " .. "W", hl.dsp.exec_cmd("/home/prin/.config/hypr/scripts/toggle-bar.sh"))

-- bluetooth stuff

hl.bind(mainMod .. " + " .. "F1", hl.dsp.exec_cmd("bluetoothctl connect \"88:0E:85:51:1D:B4\""))
hl.bind(mainMod .. " + " .. "F2", hl.dsp.exec_cmd("bluetoothctl disconnect \"88:0E:85:51:1D:B4\""))
hl.bind(mainMod .. " + " .. "F3", hl.dsp.exec_cmd("nm-connection-editor"))
hl.bind(mainMod .. " + " .. "F4", hl.dsp.exec_cmd("nwg-displays"))

hl.bind(mainMod .. " + " .. "mouse_down", hl.dsp.exec_cmd("hyprctl -q keyword cursor:zoom_factor $(hyprctl getoption cursor:zoom_factor -j | jq '.float * 1.1' )"))
hl.bind(mainMod .. " + " .. "mouse_up", hl.dsp.exec_cmd("hyprctl -q keyword cursor:zoom_factor $(hyprctl getoption cursor:zoom_factor -j | jq '(.float * 0.9) | if . < 1 then 1 else . end' )"))
hl.bind(mainMod .. " + " .. "equal", hl.dsp.exec_cmd("hyprctl -q keyword cursor:zoom_factor $(hyprctl getoption cursor:zoom_factor -j | jq '.float * 1.1' )"), { repeating = true })
hl.bind(mainMod .. " + " .. "minus", hl.dsp.exec_cmd("hyprctl -q keyword cursor:zoom_factor $(hyprctl getoption cursor:zoom_factor -j | jq '(.float * 0.9) | if . < 1 then 1 else . end' )"), { repeating = true })

hl.bind(mainMod .. " + " .. "KP_ADD", hl.dsp.exec_cmd("hyprctl -q keyword cursor:zoom_factor $(hyprctl getoption cursor:zoom_factor -j | jq '.float * 1.1' )"), { repeating = true })
hl.bind(mainMod .. " + " .. "KP_SUBTRACT", hl.dsp.exec_cmd("hyprctl -q keyword cursor:zoom_factor $(hyprctl getoption cursor:zoom_factor -j | jq '(.float * 0.9) | if . < 1 then 1 else . end' )"), { repeating = true })

hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "mouse_up", hl.dsp.exec_cmd("hyprctl -q keyword cursor:zoom_factor 1"))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "mouse_down", hl.dsp.exec_cmd("hyprctl -q keyword cursor:zoom_factor 1"))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "minus", hl.dsp.exec_cmd("hyprctl -q keyword cursor:zoom_factor 1"))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "KP_SUBTRACT", hl.dsp.exec_cmd("hyprctl -q keyword cursor:zoom_factor 1"))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 0, hl.dsp.exec_cmd("hyprctl -q keyword cursor:zoom_factor 1"))

hl.gesture({
    ["fingers"] = 4,
    ["direction"] = "horizontal",
    ["action"] = "workspace",
})
