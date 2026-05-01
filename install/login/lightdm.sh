# Configure LightDM for Omarchy multi-user login.
if omarchy-pkg-missing lightdm lightdm-gtk-greeter >/dev/null 2>&1; then
  omarchy-pkg-add lightdm lightdm-gtk-greeter
fi

omarchy-refresh-lightdm

# Enable LightDM login service.
sudo systemctl disable sddm.service greetd.service >/dev/null 2>&1 || true
sudo systemctl enable --force lightdm.service
