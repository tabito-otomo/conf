local mainMod = "SUPER"
local terminal    = "kitty"
local fileManager = "dolphin"
local menu = "hyprlauncher"
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .."+SHIFT+C",hl.dsp.window.kill())
hl.bind(mainMod .. "+M",hl.dsp.exec_cmd("command hyprshutdown --post-cmd 'shutdown -P 0' || hyprctl dispatch 'hl.dsp.exit()'"))

require("monitor")
require("input")
require("look-n-feel")
require("rules")
require("other-settings")
require("autorun")

