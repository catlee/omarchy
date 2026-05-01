echo "Ensure password field doesn't overflow on SDDM login screen"

if omarchy-cmd-present omarchy-refresh-sddm; then
  omarchy-refresh-sddm
fi
