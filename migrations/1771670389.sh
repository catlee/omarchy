echo "Add Logout option to system menu"

if omarchy-cmd-present omarchy-refresh-sddm; then
  omarchy-refresh-sddm
fi

if [[ -f /etc/sddm.conf.d/autologin.conf ]]; then
  sudo sed -i 's/^Current=.*/Current=omarchy/' /etc/sddm.conf.d/autologin.conf
fi
