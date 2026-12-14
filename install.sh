#!/usr/bin/env bash
set -e

echo "Installing core packages..."
sudo pacman -S --needed kitty tmux neovim git stow ripgrep fd base-devel unzip wl-clipboard nodejs npm go ttf-jetbrains-mono-nerd

echo "Installing Tmux Plugin Manager (TPM)..."
if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
  git clone https://github.com ~/.tmux/plugins/tpm
fi

echo "Linking dotfiles with GNU Stow..."
cd ~/dotfiles
stow tmux kitty nvim

echo "Done! Open tmux and press 'Ctrl+s' then 'I' to install tmux plugins."
