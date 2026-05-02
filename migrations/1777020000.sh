echo "Add current-user and switch-user labels to hyprlock when missing"

HYPRLOCK_CONF=~/.config/hypr/hyprlock.conf

if [[ -f $HYPRLOCK_CONF ]]; then
  if ! grep -q 'text = \$USER' "$HYPRLOCK_CONF"; then
    cat >>"$HYPRLOCK_CONF" <<'EOF'

label {
    monitor =
    text = $USER
    position = 0, 120
    halign = center
    valign = center

    font_family = JetBrainsMono Nerd Font
    font_size = 24
    color = $check_color
}
EOF
  fi

  if ! grep -q 'onclick = omarchy-switch-user' "$HYPRLOCK_CONF"; then
    cat >>"$HYPRLOCK_CONF" <<'EOF'

label {
    monitor =
    text = [ Switch user ]
    font_family = JetBrainsMono Nerd Font
    font_size = 24
    color = $check_color
    position = 0, -260
    halign = center
    valign = center

    onclick = omarchy-switch-user
}
EOF
  fi
fi
