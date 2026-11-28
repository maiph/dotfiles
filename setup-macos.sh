#!/usr/bin/env bash
set -euo pipefail

if [[ "$(uname -s)" != "Darwin" ]]; then
    echo "Skipping macOS setup: not running on macOS."
    exit 0
fi

defaults write com.apple.finder QuitMenuItem -bool true
killall Finder
