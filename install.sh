#!/usr/bin/env bash

sudo apt install \
    sway \
    waybar \
    alacritty \
    grim slurp \
    git git-delta \
    btop \
    imv \
    mpv \
    poweralertd \
    mako-notifier \
    swayosd brightnessctl \
    pipewire-audio \
    pavucontrol \
    bluez \
    # manually install: bluetuith \
    wl-clipboard \
    hyprlock \
    autotiling \
    gsimplecal \
    dbus-broker \
    xdg-desktop-portal-wlr \
    fonts-noto fonts-inter \
    xarchiver unzip \
    zsh \
    neovim \
    iwd iwgtk \
    power-profiles-daemon \
    gnupg pinentry-tty\
    build-essential

# Fonts
wget -q https://github.com/ryanoasis/nerd-fonts/releases/download/v3.4.0/JetBrainsMono.zip -O /tmp/fonts.zip
unzip /tmp/fonts.zip -d ~/.local/share/fonts/
fc-cache

# Enable brightness control
sudo usermod -a -G video $USER

mkdir -p ~/.config/nvim

cp -r sway ~/.config/
cp -r mako ~/.config/
cp -r waybar ~/.config/
cp gitconfig ~/.gitconfig
cp nvim.lua ~/.config/nvim/init.lua
cp zshrc ~/.zshrc

# Zsh plugin manager
git clone https://github.com/zdharma/zinit.git ~/.zinit

# Login from tty1 into sway
echo '[ "$(tty)" = "/dev/tty1" ] && exec dbus-run-session sway' > ~/.zprofile
