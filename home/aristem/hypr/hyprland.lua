-- Config Hyprland (Lua), chargée par Home Manager (home/aristem/hyprland.nix).
-- Un sujet = un fichier dans modules/ (copiés vers ~/.config/hypr/modules/).
-- Doc : https://wiki.hypr.land/Configuring/Start/

-- Permet à Lua de trouver les modules situés dans ~/.config/hypr/
local config_dir = os.getenv("HOME") .. "/.config/hypr/"
package.path = package.path .. ";" .. config_dir .. "?.lua;" .. config_dir .. "?/init.lua"

require("modules.autostart")
require("modules.monitors")
require("modules.appearance")
require("modules.input")
require("modules.rules")
require("modules.binds")
