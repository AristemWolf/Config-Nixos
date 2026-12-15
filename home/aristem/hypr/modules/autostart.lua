-- Autostart : transmet l'environnement Wayland à systemd / dbus.
-- Doc : https://wiki.hypr.land/Configuring/Basics/Autostart/

-- (Fusion des deux anciens handlers "hyprland.start", même ordre d'exécution.)
hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("systemctl --user import-environment PATH XDG_DATA_DIRS XDG_CONFIG_DIRS")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=Hyprland HYPRLAND_INSTANCE_SIGNATURE")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE")
end)

hl.on("hyprland.shutdown", function()
    os.execute([[
        systemctl --user stop graphical-session.target 2>/dev/null
        systemctl --user unset-environment WAYLAND_DISPLAY DISPLAY HYPRLAND_INSTANCE_SIGNATURE XDG_CURRENT_DESKTOP 2>/dev/null
        sleep 0.2
    ]])
end)
