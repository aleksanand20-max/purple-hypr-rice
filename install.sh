# PURPLE HYPR RICE — INSTALL.SH

```bash
#!/bin/bash

set -e

REPO_URL="https://github.com/YOUR_USERNAME/purple-hypr-rice.git"
INSTALL_DIR="$HOME/purple-hypr-rice"
CONFIG_DIR="$HOME/.config"
BACKUP_DIR="$HOME/.config-backup-$(date +%s)"

PURPLE='\033[1;35m'
GREEN='\033[1;32m'
RED='\033[1;31m'
BLUE='\033[1;34m'
RESET='\033[0m'

print_header() {
    clear

    echo -e "${PURPLE}"
    echo "╔══════════════════════════════════════════════╗"
    echo "║                                              ║"
    echo "║           PURPLE HYPR RICE                  ║"
    echo "║         PROFESSIONAL INSTALLER              ║"
    echo "║                                              ║"
    echo "╚══════════════════════════════════════════════╝"
    echo -e "${RESET}"
}

log() {
    echo -e "${BLUE}[INFO]${RESET} $1"
}

success() {
    echo -e "${GREEN}[OK]${RESET} $1"
}

error() {
    echo -e "${RED}[ERROR]${RESET} $1"
}

require_arch() {
    if ! grep -qi "arch" /etc/os-release; then
        error "This installer supports Arch Linux only."
        exit 1
    fi
}

check_internet() {
    log "Checking internet connection..."

    if ! ping -c 1 archlinux.org &>/dev/null; then
        error "Internet connection not available."
        exit 1
    fi

    success "Internet connection detected."
}

detect_gpu() {
    log "Detecting GPU..."

    GPU=$(lspci | grep -E "VGA|3D")

    echo "$GPU"

    if echo "$GPU" | grep -iq nvidia; then
        log "NVIDIA GPU detected."
    elif echo "$GPU" | grep -iq amd; then
        log "AMD GPU detected."
    elif echo "$GPU" | grep -iq intel; then
        log "Intel GPU detected."
    fi
}

install_dependencies() {
    log "Installing base dependencies..."

    sudo pacman -Sy --noconfirm git curl wget base-devel

    success "Base dependencies installed."
}

install_yay() {
    if command -v yay &>/dev/null; then
        success "yay already installed."
        return
    fi

    log "Installing yay AUR helper..."

    git clone https://aur.archlinux.org/yay.git /tmp/yay
    cd /tmp/yay
    makepkg -si --noconfirm

    success "yay installed."
}

clone_repo() {
    log "Cloning Purple Rice repository..."

    rm -rf "$INSTALL_DIR"

    git clone "$REPO_URL" "$INSTALL_DIR"

    cd "$INSTALL_DIR"

    success "Repository cloned."
}

install_packages() {
    log "Installing official repository packages..."

    sudo pacman -S --needed --noconfirm $(grep -v '^#' packages/pacman.txt)

    success "Pacman packages installed."

    log "Installing AUR packages..."

    yay -S --needed --noconfirm $(grep -v '^#' packages/aur.txt)

    success "AUR packages installed."
}

backup_configs() {
    log "Backing up old configuration..."

    mkdir -p "$BACKUP_DIR"

    cp -r "$CONFIG_DIR" "$BACKUP_DIR/"

    success "Backup created at: $BACKUP_DIR"
}

deploy_configs() {
    log "Deploying dotfiles..."

    mkdir -p "$CONFIG_DIR"

    rsync -a --delete configs/ ~/.config/

    success "Dotfiles deployed."
}

setup_permissions() {
    log "Setting script permissions..."

    chmod +x ~/.config/scripts/*.sh || true
    chmod +x ~/.config/rofi/*.sh || true

    success "Permissions configured."
}

setup_fish() {
    log "Configuring fish shell..."

    chsh -s /usr/bin/fish

    success "Fish shell configured."
}

enable_services() {
    log "Enabling system services..."

    sudo systemctl enable NetworkManager
    sudo systemctl enable bluetooth

    success "Services enabled."
}

setup_wallpaper() {
    log "Applying wallpaper..."

    mkdir -p ~/.config/wallpapers

    if [ -f ~/.config/scripts/wallpaper.sh ]; then
        ~/.config/scripts/wallpaper.sh
    fi

    success "Wallpaper applied."
}

finish_screen() {
    echo
    echo -e "${PURPLE}"
    echo "╔══════════════════════════════════════════════╗"
    echo "║                                              ║"
    echo "║           INSTALLATION COMPLETE              ║"
    echo "║                                              ║"
    echo "║         WELCOME TO PURPLE RICE               ║"
    echo "║                                              ║"
    echo "╚══════════════════════════════════════════════╝"
    echo -e "${RESET}"
    echo
    echo "Reboot recommended."
    echo
}

main() {
    print_header
    require_arch
    check_internet
    detect_gpu
    install_dependencies
    install_yay
    clone_repo
    install_packages
    backup_configs
    deploy_configs
    setup_permissions
    setup_fish
    enable_services
    setup_wallpaper
    finish_screen
}

main
```

---

# REQUIRED FILES

Repository structure:

```bash
purple-hypr-rice/
├── install.sh
├── packages/
│   ├── pacman.txt
│   └── aur.txt
└── configs/
```

---

# packages/pacman.txt

```bash
hyprland
waybar
rofi-wayland
alacritty
dolphin
fish
fastfetch
awww
swaync
wl-clipboard
grim
slurp
pamixer
playerctl
brightnessctl
network-manager-applet
bluez
bluez-utils
blueman
papirus-icon-theme
noto-fonts
noto-fonts-cjk
noto-fonts-emoji
qt5-wayland
qt6-wayland
polkit-kde-agent
xdg-desktop-portal-hyprland
```

---

# packages/aur.txt

```bash
bibata-cursor-theme
catppuccin-gtk-theme-mocha
cava
```

---

# HOW TO RUN

```bash
chmod +x install.sh
./install.sh
```

Future one-line install:

```bash
bash <(curl -s https://raw.githubusercontent.com/YOUR_USERNAME/purple-hypr-rice/main/install.sh)
```
