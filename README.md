# XFCE with Windows 10 Theme and XRDP Installer

This project provides an automated installation script to set up XFCE desktop environment with a Windows 10 theme and XRDP for remote desktop access on Ubuntu/Debian-based systems.

## Features

- **XFCE Desktop Environment**: Lightweight and customizable desktop environment
- **Windows 10 Theme**: Complete Windows 10 look and feel including:
  - Windows 10 Dark GTK theme
  - Windows 10 icon pack
  - Windows 10 wallpaper
- **XRDP**: Remote Desktop Protocol server for connecting from Windows RDP client
- **Additional Tools**: System monitoring utilities (htop, btop, iftop)
- **Optional**: Brave browser installation

## Requirements

- Ubuntu 18.04+ or Debian 10+
- sudo/root privileges
- Internet connection

## Quick Start

1. Download the installation script:
   ```bash
   wget https://raw.githubusercontent.com/your-repo/install-xfce-win10.sh
   ```

2. Make it executable:
   ```bash
   chmod +x install-xfce-win10.sh
   ```

3. Run the installer:
   ```bash
   ./install-xfce-win10.sh
   ```

## Manual Installation Steps

The installer performs the following steps automatically:

### 1. System Update
```bash
sudo apt update
```

### 2. Add Repository
```bash
sudo add-apt-repository ppa:xubuntu-dev/extras -y
sudo apt update
```

### 3. Install XFCE and Plugins
```bash
sudo apt install xfce4 xfce4-goodies xfce4-panel xfce4-whiskermenu-plugin xfce4-docklike-plugin xfce4-panel-profiles -y
```

### 4. Install Theme Engines
```bash
sudo apt install gtk2-engines-murrine unzip -y
```

### 5. Install Windows 10 Icons
```bash
wget -O ~/Win10-icons.zip https://github.com/B00merang-Artwork/Windows-10/archive/master.zip
mkdir -p ~/.themes ~/.icons
unzip ~/Win10-icons.zip -d ~/.icons
gtk-update-icon-cache ~/.icons/Windows-10-master/
```

### 6. Install Windows 10 Theme
```bash
wget https://github.com/B00merang-Project/Windows-10-Dark/archive/refs/tags/3.2.1-dark.zip
mv 3.2.1-dark.zip ~/.themes/
cd ~/.themes/
unzip 3.2.1-dark.zip
rm 3.2.1-dark.zip
```

### 7. Install and Configure XRDP
```bash
sudo apt install xrdp -y
sudo systemctl enable xrdp
sudo systemctl start xrdp
echo "xfce4-session" | tee ~/.xsession
chmod +x ~/.xsession
sudo systemctl restart xrdp
```

## Post-Installation Configuration

### Applying the Windows 10 Theme

After installation, apply the theme manually:

1. **Appearance Settings**:
   - Open Settings → Appearance
   - Select "Windows-10-Dark" from the Style dropdown

2. **Window Manager Settings**:
   - Open Settings → Window Manager
   - Select "Windows-10-Dark" from the Style dropdown

3. **Icon Theme**:
   - Open Settings → Icons
   - Select "Windows-10-master" from the Icon theme dropdown

4. **Background**:
   - Open Settings → Desktop
   - Select the Windows 10 wallpaper from /usr/share/backgrounds/xfce/Windows-10.jpg

### Remote Desktop Connection

Connect to your system using Remote Desktop Protocol:

1. **From Windows**:
   - Open Remote Desktop Connection (mstsc.exe)
   - Enter the IP address of your Linux system
   - Use your system username and password

2. **Find Your IP Address**:
   ```bash
   hostname -I | awk '{print $1}'
   ```

3. **XRDP Details**:
   - Port: 3389 (default)
   - Protocol: RDP
   - Authentication: System credentials

## System Monitoring

The installer includes system monitoring tools:

- **htop**: Interactive process viewer
  ```bash
  htop
  ```

- **btop**: Modern process monitor with graphs
  ```bash
  btop
  ```

- **iftop**: Network bandwidth monitor
  ```bash
  sudo iftop
  ```

## Troubleshooting

### XRDP Connection Issues

1. **Check XRDP Status**:
   ```bash
   sudo systemctl status xrdp
   ```

2. **Restart XRDP**:
   ```bash
   sudo systemctl restart xrdp
   ```

3. **Check Firewall**:
   ```bash
   sudo ufw status
   sudo ufw allow 3389/tcp
   ```

### Theme Not Applying

1. **Clear Theme Cache**:
   ```bash
   gtk-update-icon-cache ~/.icons/Windows-10-master/
   ```

2. **Log Out and Back In**: Sometimes a full logout/login cycle is needed.

### Audio in Remote Desktop

XRDP doesn't support audio forwarding by default. For audio, consider:
- PulseAudio modules for network streaming
- Alternative remote desktop solutions like NoMachine

## Uninstallation

To remove XFCE and related packages:

```bash
sudo apt remove xfce4 xfce4-goodies xfce4-panel xfce4-whiskermenu-plugin xfce4-docklike-plugin xfce4-panel-profiles xrdp -y
sudo apt autoremove -y
```

To remove themes and icons:

```bash
rm -rf ~/.themes/Windows-10-Dark-*
rm -rf ~/.icons/Windows-10-master
```

## Security Considerations

- XRDP uses your system credentials for authentication
- Consider using SSH keys for additional security
- Regular system updates are recommended
- Configure firewall rules appropriately

## Contributing

Feel free to submit issues and pull requests to improve this installer.

## License

This project is licensed under the MIT License.

## Credits

- **Windows 10 Theme**: [B00merang Project](https://github.com/B00merang-Project)
- **Windows 10 Icons**: [B00merang Artwork](https://github.com/B00merang-Artwork)
- **XFCE Desktop**: [XFCE Team](https://xfce.org/)
- **XRDP**: [XRDP Project](https://github.com/neutrinolabs/xrdp)