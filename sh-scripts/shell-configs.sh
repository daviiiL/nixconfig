#!/usr/bin/env bash
set -euo pipefail

niri_branch=darkshell
[[ ${1:-} == -u || ${1:-} == --ultrawide ]] && niri_branch=darkshell-ultrawide

clone() {
  local dir=$HOME/.config/$1
  [[ -e $dir ]] && mv "$dir" "$dir-backup-$(date +%Y%m%d-%H%M%S)"
  git clone -b "$2" "git@github.com:daviiiL/$1.git" "$dir"
}

mkdir -p "$HOME/.config"
clone niri "$niri_branch"
clone quickshell darkshell/niri
