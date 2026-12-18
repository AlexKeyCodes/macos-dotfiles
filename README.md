Personal terminal configuration with Zsh, Starship, and Ghostty using Catppuccin theme.

- Terminal: [Ghostty](https://ghostty.org/)
- Shell: zsh
- Plugin Manager: [Antidote](https://antidote.sh/)
- Plugins:
    - [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)
    - [zsh-completions](https://github.com/zsh-users/zsh-completions)
    - [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)
- Prompt: [Starship](https://starship.rs/)
- Search: fzf
- File Management: yazi
- Editor: [Neovim](https://neovim.io/) ([LazyVim](https://www.lazyvim.org/))
- Window Management (macOS): [Rectangle](https://rectangleapp.com/)
- Mouse (macOS): [LinearMouse](https://linearmouse.app/) — reverses scrolling for mice only, so the trackpad keeps natural scrolling

## Prerequisites

Install these before running the setup:

```bash
# Nerd Font (FiraCode or MesloLGS NF)

# FiraCode Nerd Font
wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.4.0/FiraCode.zip
unzip FiraCode.zip -d FiraCode/

# MesloLGS Nerd Font (alternative)
wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.4.0/Meslo.zip
unzip Meslo.zip -d Meslo/

# Arch / Fedora Install (choose one font)
mkdir -p ~/.local/share/fonts
# For FiraCode:
cp FiraCode/*.ttf ~/.local/share/fonts/
# For Meslo:
cp Meslo/*.ttf ~/.local/share/fonts/
fc-cache -fv
rm -rf FiraCode/ FiraCode.zip Meslo/ Meslo.zip

# MacOS Install (choose one font)
# For FiraCode:
cp FiraCode/*.ttf ~/Library/Fonts/
# For Meslo:
cp Meslo/*.ttf ~/Library/Fonts/
rm -rf FiraCode/ FiraCode.zip Meslo/ Meslo.zip

# Arch Linux
sudo pacman -S zsh starship ghostty neovim stow yazi ffmpeg 7zip jq poppler fd ripgrep fzf zoxide imagemagick

# Fedora (No yazi yet...)
sudo dnf install zsh starship ghostty neovim stow fzf

# macOS: run from the cloned dotfiles directory (installs everything in the Brewfile, including the Meslo Nerd Font)
brew bundle
```

## Installation

```bash
git clone git@github.com:AlexKeyCodes/macos-dotfiles.git dotfiles
cd dotfiles
stow -t ~ ghostty
stow -t ~ zsh
stow -t ~ starship
stow -t ~ nvim
stow -t ~ linearmouse  # macOS only
```

**LinearMouse**: Leave *Natural scrolling* enabled in System Settings. LinearMouse reverses it for any connected mouse. Launch it once, grant Accessibility permission, and enable *Start at login*.

**Rectangle**: Rectangle can't be symlinked because it renames its config file after importing it. Copy the config into place **before** launching Rectangle for the first time:

```bash
mkdir -p ~/Library/Application\ Support/Rectangle
cp rectangle/RectangleConfig.json ~/Library/Application\ Support/Rectangle/
```

To update the saved config after changing settings, go to Rectangle → Settings → App Settings → **Export** and save over `rectangle/RectangleConfig.json`.

## ⚠️ Important

**Example files**: The `zsh/.aliases` and `zsh/.zshrc` files are examples only. The `.aliases` file contains personal project paths and SSH connections - modify these before using. The `.zshrc` file is not stowed, just use it as a reference for your own configuration.

**Adding plugins**: Edit `zsh/.zsh_plugins.txt` and run `antidote install` to update.

