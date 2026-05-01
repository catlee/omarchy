echo "Install SDDM PAM hook to keep ~/.dmrc in sync for all sessions"

if omarchy-cmd-present omarchy-refresh-sddm-pam; then
  omarchy-refresh-sddm-pam
fi
