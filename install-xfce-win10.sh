#!/bin/bash

# XFCE with Windows 10 Theme and XRDP Installer
# This script installs XFCE desktop environment with Windows 10 theme and configures XRDP for remote desktop access

set -e

echo "Starting XFCE with Windows 10 Theme and XRDP installation..."

# Update system packages
echo "Updating system packages..."
sudo apt update

# Add Xubuntu extras repository
echo "Adding Xubuntu extras repository..."
sudo add-apt-repository ppa:xubuntu-dev/extras -y
sudo apt update

# Install XFCE desktop environment and plugins
echo "Installing XFCE desktop environment and plugins..."
sudo apt install xfce4 xfce4-goodies xfce4-panel xfce4-whiskermenu-plugin xfce4-docklike-plugin xfce4-panel-profiles -y

# Install required theme engines
echo "Installing theme engines..."
sudo apt install gtk2-engines-murrine unzip -y

# Install Windows 10 icons from local file
echo "Installing Windows 10 icons from local file..."
mkdir -p ~/.themes ~/.icons
unzip ./Win10-icons.zip -d ~/.icons
gtk-update-icon-cache ~/.icons/Windows-10-master/

# Install Windows 10 background from local file
echo "Installing Windows 10 background from local file..."
sudo cp ./Windows-10.jpg /usr/share/backgrounds/xfce/Windows-10.jpg

# Install Windows 10 Dark theme from local file
echo "Installing Windows 10 Dark theme from local file..."
mkdir -p ~/.themes
cp ./win10-dark-theme.zip ~/.themes/
cd ~/.themes/
unzip win10-dark-theme.zip
rm win10-dark-theme.zip
cd ~

# Install and configure XRDP
echo "Installing XRDP for remote desktop access..."
sudo apt install xrdp -y
sudo systemctl enable xrdp
sudo systemctl start xrdp

# Configure XFCE session for XRDP
echo "Configuring XFCE session for XRDP..."
echo "xfce4-session" | tee ~/.xsession
chmod +x ~/.xsession
sudo systemctl restart xrdp

# Install additional useful tools
echo "Installing additional system monitoring tools..."
sudo apt install htop btop iftop -y

# Optional: Install Brave browser
read -p "Do you want to install Brave browser? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]
then
    echo "Installing Brave browser..."
    sudo curl -fsS https://dl.brave.com/install.sh | sh
fi

echo "Installation completed successfully!"
echo ""
echo "To apply the Windows 10 theme:"
echo "1. Go to Settings > Appearance"
echo "2. Select 'Windows-10-Dark' from the Style dropdown"
echo "3. Go to Settings > Window Manager"
echo "4. Select 'Windows-10-Dark' from the Style dropdown"
echo "5. Go to Settings > Icons"
echo "6. Select 'Windows-10-master' from the Icon theme dropdown"
echo ""
echo "XRDP is now running. You can connect remotely using:"
echo "- IP address: $(hostname -I | awk '{print $1}')"
echo "- Default port: 3389"
echo "- Username: $(whoami)"
echo "- Password: your system password"
echo ""
echo "Use 'btop' or 'htop' for system monitoring."
