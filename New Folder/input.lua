hl.config({
    input={
        kb_layout="pl",
        kb_variant=",qwerty",
        repeat_delay=330,
        repeat_rate=40,
        sensitivity = 0,
        accel_profile="flat"
    },
    misc={
        middle_click_paste=false
    }
})
local mainMod = "SUPER"
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + mouse:274",hl.dsp.focus({workspace ="emptym" }),{mouse=true})
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind(mainMod .. "+F",hl.dsp.window.fullscreen({action="toggle",mode="maximized"}))

hl.bind(mainMod .. "+B",hl.dsp.exec_cmd("flatpak run app.zen_browser.zen"))

for i=1,10 do
    local key=i%10
    hl.bind(mainMod .. " + " .. key,hl.dsp.focus({workspace=i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,hl.dsp.window.move({workspace=i}))
    end
for i=1,4 do
    local keys={'left','right','up','down'}
    hl.bind(mainMod.."+"..keys[i],hl.dsp.focus({direction=keys[i]}))
    hl.bind(mainMod.."+SHIFT+"..keys[i],hl.dsp.window.move({direction=keys[i],relative=true}))
    end
hl.bind("Print", function()
    local mon = hl.get_active_monitor()
    local n = mon and mon.id or 0
    hl.exec_cmd("flameshot screen --number " .. n .. " --edit")
    end)

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
