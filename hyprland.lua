-- Migrated from hyprland.conf for Hyprland 0.57.
-- Add the migrated env_var.conf and media-binds.conf settings before daily use.

hl.monitor({ output = "DP-2", mode = "preferred", position = "0x0", scale = "auto", transform = 1 })
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080", position = "1200x280", scale = "auto" })
hl.monitor({ output = "eDP-1", mode = "preferred", position = "3120x740", scale = "auto" })

for workspace, monitor in ipairs({ "DP-2", "DP-2", "HDMI-A-1", "HDMI-A-1", "HDMI-A-1", "eDP-1" }) do
    hl.workspace_rule({ workspace = tostring(workspace), monitor = monitor })
end

hl.config({
    input = {
        kb_layout = "br",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",
        follow_mouse = 1,
        scroll_factor = 0.6,
        sensitivity = 0,
        touchpad = {
            natural_scroll = true,
            scroll_factor = 0.2
--         ,["tap-and-drag"] = true,
        },
    },
    xwayland = { force_zero_scaling = true },
    general = {
        gaps_in = 4,
        gaps_out = 5,
        border_size = 2,
        ["col.active_border"] = "rgb(71D7F6)",
        ["col.inactive_border"] = "rgb(313244)",
        layout = "dwindle",
    },
    misc = {
	allow_session_lock_restore = true,
	disable_hyprland_logo = true,
        mouse_move_enables_dpms = true,
        key_press_enables_dpms = true,
    },
    decoration = {
        rounding = 5,
        blur = { enabled = true, size = 7, passes = 4, new_optimizations = true },
    },
    animations = { enabled = true },
    dwindle = { preserve_split = true },
    master = { new_status = "master" },
})


hl.curve("myBezier", { type = "bezier", points = { { 0.10, 0.9 }, { 0.1, 1.05 } } })
hl.animation({ leaf = "windows", enabled = true, speed = 7, bezier = "myBezier", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 7, bezier = "myBezier", style = "slide" })
hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 7, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "default" })

local hyprv = "~/.config/HyprV/hyprv_util"
hl.on("hyprland.start", function()
    hl.exec_cmd("~/.config/hypr/xdg-portal-hyprland")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
    hl.exec_cmd("sleep 0.5 && awww-daemon")
    hl.exec_cmd("waybar")
    hl.dispatch(hl.dsp.focus({ monitor = "2" }))
    hl.exec_cmd("mako")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("wl-paste --watch cliphist store")
    hl.exec_cmd("sleep 1 && " .. hyprv .. " setbg")
end)

local dsp = hl.dsp
hl.bind("ALT + Q", dsp.exec_cmd("kitty"))
hl.bind("SUPER + W", dsp.window.close())
hl.bind("SUPER + L", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.config/hyprmatrixlock/lock.sh"))
hl.bind("SUPER + F", dsp.exec_cmd("~/.config/swaylock/full_transparency.py"))
hl.bind("SUPER + M", dsp.exec_cmd("wlogout --protocol layer-shell"))
hl.bind("SUPER + SHIFT + M", dsp.exit())
hl.bind("ALT + E", dsp.exec_cmd("thunar"))
hl.bind("SUPER + V", dsp.window.float())
hl.bind("SUPER + SPACE", dsp.exec_cmd("wofi -L 15"))
hl.bind("SUPER + P", dsp.window.pseudo())
hl.bind("SUPER + J", dsp.layout("togglesplit"))
hl.bind("SUPER + S", dsp.exec_cmd([[grim -g "$(slurp)" - | swappy -f -]]))
hl.bind("ALT + V", dsp.exec_cmd("cliphist list | wofi -dmenu | cliphist decode | wl-copy"))
-- Enable after checking how the installed HyprV switches profiles.
-- hl.bind("SUPER + SHIFT + T", dsp.exec_cmd(hyprv .. " vswitch"))
hl.bind("SUPER + O", dsp.exec_cmd("obsidian"))

hl.bind("SUPER + Left", dsp.focus({ direction = "l" }))
hl.bind("SUPER + Right", dsp.focus({ direction = "r" }))
hl.bind("SUPER + Up", dsp.focus({ direction = "u" }))
hl.bind("SUPER + Down", dsp.focus({ direction = "d" }))
hl.bind("ALT + TAB", dsp.focus({ workspace = "e+1" }))

for workspace = 1, 10 do
    local key = tostring(workspace % 10)
    local modifier = workspace <= 7 and "ALT" or "SUPER"
    hl.bind(modifier .. " + " .. key, dsp.focus({ workspace = tostring(workspace) }))
    hl.bind("SUPER + SHIFT + " .. key, dsp.window.move({ workspace = tostring(workspace), follow = true }))
end

hl.bind("SUPER + mouse_down", dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up", dsp.focus({ workspace = "e-1" }))
hl.bind("SUPER + mouse:272", dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", dsp.window.resize(), { mouse = true })
