#!/usr/bin/env bash

# Vitesse for tmux
# Inspired by catppuccin/tmux, themed after antfu/vscode-theme-vitesse.

# Set path of script
PLUGIN_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

tmux source "${PLUGIN_DIR}/vitesse_options_tmux.conf"
tmux source "${PLUGIN_DIR}/vitesse_tmux.conf"
