echo "Update Hypr autostart environment import to avoid stale Xauthority between sessions"

AUTOSTART_CONF="$HOME/.config/hypr/autostart.conf"

if [[ ! -f "$AUTOSTART_CONF" ]]; then
  exit 0
fi

sed -i '/^exec-once = systemctl --user import-environment $(env | cut -d'\''='\'' -f 1)$/d' "$AUTOSTART_CONF"
sed -i '/^exec-once = dbus-update-activation-environment --systemd --all$/d' "$AUTOSTART_CONF"

if ! grep -q '^exec-once = systemctl --user unset-environment DISPLAY WAYLAND_DISPLAY XAUTHORITY HYPRLAND_INSTANCE_SIGNATURE$' "$AUTOSTART_CONF"; then
  cat >>"$AUTOSTART_CONF" <<'EOF'

# Keep systemd/dbus activation env aligned with the current Hypr session.
# Prevent stale DISPLAY/XAUTHORITY from previous multiuser sessions.
exec-once = systemctl --user unset-environment DISPLAY WAYLAND_DISPLAY XAUTHORITY HYPRLAND_INSTANCE_SIGNATURE
exec-once = systemctl --user import-environment DISPLAY WAYLAND_DISPLAY XAUTHORITY XDG_SESSION_TYPE XDG_CURRENT_DESKTOP XDG_SESSION_DESKTOP XDG_RUNTIME_DIR DBUS_SESSION_BUS_ADDRESS HYPRLAND_INSTANCE_SIGNATURE
exec-once = dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY XAUTHORITY XDG_SESSION_TYPE XDG_CURRENT_DESKTOP XDG_SESSION_DESKTOP XDG_RUNTIME_DIR DBUS_SESSION_BUS_ADDRESS HYPRLAND_INSTANCE_SIGNATURE
EOF
fi
