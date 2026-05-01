echo "Switch display manager default to greetd + tuigreet"

if omarchy-cmd-present omarchy-pkg-add; then
  omarchy-pkg-add greetd greetd-tuigreet || true
fi

if omarchy-cmd-present omarchy-refresh-greetd; then
  omarchy-refresh-greetd || true
fi

if systemctl is-enabled sddm.service >/dev/null 2>&1; then
  sudo systemctl disable sddm.service || true
fi

sudo systemctl enable greetd.service || true
