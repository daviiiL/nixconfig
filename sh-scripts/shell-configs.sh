#!/usr/bin/env bash
set -euo pipefail

clone() {
  local dir=$HOME/.config/$1
  [[ -e $dir ]] && mv "$dir" "$dir-backup-$(date +%Y%m%d-%H%M%S)"
  git clone -b "$2" "git@github.com:daviiiL/$1.git" "$dir"
}

mkdir -p "$HOME/.config"
clone quickshell darkshell/niri
