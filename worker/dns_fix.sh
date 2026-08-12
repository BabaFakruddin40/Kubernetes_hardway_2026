# Edit systemd-resolved configuration
sudo sed -i 's/#DNS=/DNS=8.8.8.8 1.1.1.1/' /etc/systemd/resolved.conf

# Restart systemd-resolved
sudo systemctl restart systemd-resolved

# Re-link resolv.conf to point to systemd-resolved stub
sudo ln -sf /run/systemd/resolve/resolv.conf /etc/resolv.conf
