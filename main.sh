#!/bin/bash
set -e

echo "Updating packages..."
sudo apt update
sudo apt upgrade -y

echo "Installing Xorg (display server)..."
sudo apt install -y xorg xserver-xorg-core xserver-xorg-video-all

echo "Installing XFCE desktop environment..."
sudo apt install -y xfce4 xfce4-goodies

echo "Installing LightDM display manager..."
sudo apt install -y lightdm lightdm-gtk-greeter lightdm-gtk-greeter-settings

echo "Setting LightDM as default display manager..."
sudo debconf-set-selections <<< "lightdm shared/default-x-display-manager select lightdm"
sudo dpkg-reconfigure -f noninteractive lightdm

echo "Enabling LightDM service..."
sudo systemctl enable lightdm

echo "Restarting LightDM..."
sudo systemctl restart lightdm

echo ""
echo "===================================================="
echo " XFCE installation complete!"
echo " Reboot to start the graphical environment:"
echo "   sudo reboot"
echo "===================================================="
