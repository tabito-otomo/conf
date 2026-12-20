-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
hl.config({
    misc = {
        disable_hyprland_logo=1,
        disable_splash_rendering=1,
        background_color=0x0
    }
})
hl.monitor({
    output="",
    vrr=1
})
hl.monitor({
    output="desc:Hewlett Packard HUIPUDA185 0x00000001",
    mode="highrr",
    vrr=0,
    transform=1,
    position ="0x24",
    supports_hdr=-1
})
