#!/usr/bin/env bash
set -euo pipefail

if [[ "$(uname -s)" != "Darwin" ]]; then
    echo "Skipping macOS setup: not running on macOS."
    exit 0
fi

# Language and region: US English, Portuguese secondary, Portugal region.
defaults write NSGlobalDomain AppleLanguages -array "en-US" "pt-PT"
defaults write NSGlobalDomain AppleLocale -string "en_US@rg=ptzzzz"

# Appearance.
defaults write NSGlobalDomain AppleInterfaceStyle -string "Dark"

# Keyboard: fast repeat, short initial delay, and standard F1–F12 keys.
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain com.apple.keyboard.fnState -bool true

# Mouse and trackpad: traditional scrolling, no swipe navigation or acceleration.
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false
defaults write NSGlobalDomain AppleEnableSwipeNavigateWithScrolls -bool false
defaults write NSGlobalDomain com.apple.mouse.linear -bool true
# Disable enlarging the pointer when shaking it.
defaults write NSGlobalDomain CGDisableCursorLocationMagnification -bool true

# Window management: leave tiling to a dedicated window manager.
defaults write com.apple.WindowManager EnableTilingByEdgeDrag -bool false
defaults write com.apple.WindowManager EnableTopTilingByEdgeDrag -bool false
defaults write com.apple.WindowManager EnableTilingOptionAccelerator -bool false
defaults write com.apple.WindowManager EnableTiledWindowMargins -bool false

# Dock: compact, automatically hidden, without recent apps or separate minimized windows.
defaults write com.apple.dock tilesize -float 49
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock minimize-to-application -bool true
defaults write com.apple.dock show-recents -bool false

# Finder: prefer list view and allow quitting from the menu.
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
defaults write com.apple.finder QuitMenuItem -bool true

# Screenshots and screen recordings: save in Pictures instead of Desktop.
mkdir -p "$HOME/Pictures"
defaults write com.apple.screencapture location -string "$HOME/Pictures"
defaults write com.apple.screencapture location-screenshot -string "$HOME/Pictures"
defaults write com.apple.screencapture location-screenrecording -string "$HOME/Pictures"

# Restart affected UI processes; they may not be running yet on a fresh setup.
killall Dock Finder SystemUIServer 2>/dev/null || true

echo "macOS preferences configured. Log out and back in for all changes to take effect."
