# Install Omarchy greetd + tuigreet login manager
omarchy-refresh-greetd

# Enable greetd and disable SDDM if present
sudo systemctl disable sddm.service >/dev/null 2>&1 || true
sudo systemctl enable greetd.service
