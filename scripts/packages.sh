#!/usr/bin/env bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/utils.sh"

set -e

header "Installing Packages"

if ! command -v paru >/dev/null 2>&1; then
    warn "paru is not installed."
    info "Installing paru..."

    sudo pacman -S --needed paru || die "Failed to install paru."

    hash -r

    success "paru installed."
fi

COMPOSITOR="$1"

if [[ -z "$COMPOSITOR" ]]; then
    die "Usage: ./packages.sh [umbriel|niri|hyprland]"
fi

COMMON_PACKAGES=(
    wl-clipboard
    gnome-keyring
    libsecret
    xdg-user-dirs
    xdg-utils
    sddm
    qt5-wayland
    qt6-wayland
    adw-gtk-theme
    kitty
    vlc
    neovim
    mpv
    yt-dlp
    luciole
    yazi
    nautilus
    gvfs-mtp
    gparted
    nodejs
    npm
    stylua
    python-pipx
    brave-origin-bin
    gnome-tweaks
    capitaine-cursors
    qbittorrent
    ttf-jetbrains-mono-nerd
    otf-geist-mono-nerd
    adobe-source-serif-fonts
    vscodium
    localsend
    spotify-launcher
    ente-auth-bin
)

UMBRIEL_PACKAGES=(
    umbriel
    xdg-desktop-portal-gtk
    xdg-desktop-portal-umbriel
    noctalia
  )

NIRI_PACKAGES=(
    niri
    xdg-desktop-portal-gtk
    xdg-desktop-portal-gnome
    xwayland-satellite
    noctalia
)

HYPRLAND_PACKAGES=(
    hyprland
    xdg-desktop-portal-gtk
    xdg-desktop-portal-hyprland
    hyprpicker
    noctalia
    grim
    slurp
)

case "$COMPOSITOR" in
    umbriel)
        PACKAGES=("${COMMON_PACKAGES[@]}" "${UMBRIEL_PACKAGES[@]}")
        ;;

    niri)
        PACKAGES=("${COMMON_PACKAGES[@]}" "${NIRI_PACKAGES[@]}")
        ;;

    hyprland)
        PACKAGES=("${COMMON_PACKAGES[@]}" "${HYPRLAND_PACKAGES[@]}")
        ;;

    *)
        die "Unknown compositor: $COMPOSITOR"
        ;;
esac

info "Installing packages..."

paru -S --needed "${PACKAGES[@]}"

success "All packages installed."

