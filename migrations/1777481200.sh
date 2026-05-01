echo "Install hyprlock logind bridge user service"

if omarchy-cmd-present omarchy-refresh-hyprlock-logind-bridge; then
  omarchy-refresh-hyprlock-logind-bridge || true
fi
