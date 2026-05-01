echo "Add Omarchy SDDM last-session wrapper and keep ~/.dmrc in sync for Hyprland"

if omarchy-cmd-present omarchy-refresh-sddm-sessions; then
  omarchy-refresh-sddm-sessions
fi

AUTOSTART_CONF="$HOME/.config/hypr/autostart.conf"
SAVE_LINE='exec-once = /usr/local/lib/omarchy/omarchy-sddm-session-save hyprland-uwsm.desktop'

if [[ -f "$AUTOSTART_CONF" ]] && ! grep -q "^$SAVE_LINE$" "$AUTOSTART_CONF"; then
  printf "\n# Keep ~/.dmrc updated when logging in directly to Hyprland.\n%s\n" "$SAVE_LINE" >>"$AUTOSTART_CONF"
fi
