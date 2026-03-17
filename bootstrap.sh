#!/bin/bash
set -e

# install homebrew if missing
if ! command -v brew &>/dev/null; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# install tools
brew install fish zellij neovim lazygit zoxide fd bat fzf bun

# install kitty
brew install --cask kitty

# link configs
DOTFILES="$(cd "$(dirname "$0")" && pwd)"

mkdir -p ~/.config/fish ~/.config/kitty ~/.config/zellij ~/.config/nvim

ln -sfn "$DOTFILES/fish/config.fish" ~/.config/fish/config.fish
ln -sfn "$DOTFILES/kitty/kitty.conf" ~/.config/kitty/kitty.conf
ln -sfn "$DOTFILES/zellij/config.kdl" ~/.config/zellij/config.kdl
ln -sfn "$DOTFILES/nvim" ~/.config/nvim
