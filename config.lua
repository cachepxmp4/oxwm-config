-- colors
local colors = {
    fg     = "#e5e5e5",
    bg     = "#000000",
    gray   = "#262626",
    light  = "#a3a3a3",
    white  = "#ffffff",
}

-- variables
local modkey   = "Mod4"
local terminal = "xterm"
local tags     = { "1", "2", "3", "4", "5", "6", "7", "8", "9" }
local dmenu    = string.format(
    "dmenu_run -nb '%s' -nf '%s' -sb '%s' -sf '%s'",
    colors.bg, colors.light, colors.gray, colors.white
)

-- autostart
oxwm.autostart("xrandr --output eDP-1 --1920x1080 --primary")
oxwm.autostart("DISPLAY=:0 --no-fehbg --bg-fill /home/larp/.config/oxwm/yuke.jpg")

-- general
oxwm.set_terminal(terminal)
oxwm.set_modkey(modkey)
oxwm.set_tags(tags)
oxwm.set_floating_position("center")

-- appearance
oxwm.border.set_width(2)
oxwm.border.set_focused_color(colors.light)
oxwm.border.set_unfocused_color(colors.gray)

oxwm.gaps.set_enabled(true)
oxwm.gaps.set_inner(6, 6)
oxwm.gaps.set_outer(6, 6)

-- bar
oxwm.bar.set_font("JetBrainsMono Nerd Font:size=10")
oxwm.bar.set_scheme_normal(colors.light, colors.bg, colors.gray)
oxwm.bar.set_scheme_occupied(colors.white, colors.bg, colors.light)
oxwm.bar.set_scheme_selected(colors.white, colors.gray, colors.white)

oxwm.bar.set_blocks({
    oxwm.bar.block.shell({
        format = " {}",
        command = "uname -r",
        interval = 3600,
        color = colors.light,
        underline = true,
    }),
    oxwm.bar.block.ram({
        format = " {used}/{total} GB",
        interval = 5,
        color = colors.light,
        underline = true,
    }),
    oxwm.bar.block.battery({
        charging = " {}%",
        discharging = " {}%",
        full = " 100%",
        battery_name = "BAT0",
        interval = 10,
        color = colors.light,
        underline = true,
    }),
    oxwm.bar.block.datetime({
        format = " {}",
        date_format = "%a %b %d  %-I:%M %P",
        interval = 30,
        color = colors.white,
        underline = true,
    }),
})

-- binds
oxwm.key.bind({ modkey }, "Q", oxwm.spawn(terminal))
oxwm.key.bind({ modkey }, "R", oxwm.spawn(dmenu))
oxwm.key.bind({ modkey }, "C", oxwm.client.kill())
oxwm.key.bind({ modkey }, "F", oxwm.client.toggle_fullscreen())
oxwm.key.bind({ modkey }, "V", oxwm.client.toggle_floating())
oxwm.key.bind({ modkey }, "A", oxwm.toggle_gaps())

oxwm.key.bind({ modkey }, "J", oxwm.client.focus_next())
oxwm.key.bind({ modkey }, "K", oxwm.client.focus_prev())
oxwm.key.bind({ modkey, "Shift" }, "J", oxwm.client.move_next())
oxwm.key.bind({ modkey, "Shift" }, "K", oxwm.client.move_prev())
oxwm.key.bind({ modkey }, "H", oxwm.set_master_factor(-0.05))
oxwm.key.bind({ modkey }, "L", oxwm.set_master_factor(0.05))

oxwm.key.bind({ modkey }, "T", oxwm.layout.set("tiling"))
oxwm.key.bind({ modkey }, "M", oxwm.layout.set("monocle"))
oxwm.key.bind({ modkey }, "G", oxwm.layout.set("grid"))

oxwm.key.bind({ modkey, "Shift" }, "R", oxwm.reload())
oxwm.key.bind({ modkey, "Shift" }, "Q", oxwm.quit())

-- tags
for i = 1, 9 do
    local key = tostring(i)
    oxwm.key.bind({ modkey }, key, oxwm.tag.view(i - 1))
    oxwm.key.bind({ modkey, "Shift" }, key, oxwm.tag.move_to(i - 1))
end
