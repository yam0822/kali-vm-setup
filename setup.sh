#!/usr/bin/env bash
# kali-vm-setup — provision a fresh Kali Linux VM.
# Run as your normal user; it uses sudo where needed.
set -uo pipefail

info() { printf '\n\033[1;34m[*]\033[0m %s\n' "$*"; }
ok()   { printf '\033[1;32m[+]\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[!]\033[0m %s\n' "$*"; }

APT_PACKAGES=(seclists gobuster exiftool stegseek ksnip flameshot ruby snapd)

usage() {
  cat <<USAGE
kali-vm-setup

Usage: ./setup.sh [options]
  (no options)     same as --all
  --all            run everything
  --tools          install apt packages, btop (snap), and zsteg (gem)
  --yam            install the yam cheatsheet tool
  --pimpmykali     run pimpmykali (prompted; changes system settings)
  -h, --help       show this help
USAGE
}

install_tools() {
  info "Updating apt and installing packages: ${APT_PACKAGES[*]}"
  sudo apt-get update -y
  sudo apt-get install -y "${APT_PACKAGES[@]}"

  info "Installing btop via snap"
  if command -v snap >/dev/null 2>&1; then
    sudo snap install btop || warn "snap install btop failed (is snapd running?)"
  else
    warn "snap not available; skipping btop"
  fi

  info "Installing zsteg (gem)"
  sudo gem install zsteg || warn "gem install zsteg failed"
  ok "Tools installed"
}

install_yam() {
  info "Installing yam (https://github.com/yam0822/yam)"
  wget -O yam_installer.sh https://raw.githubusercontent.com/yam0822/yam/main/yam_installer.sh
  chmod +x yam_installer.sh
  ./yam_installer.sh
  ok "yam installed"
}

run_pimpmykali() {
  info "pimpmykali fixes a newly imported Kali VM but changes system settings."
  read -rp "Run pimpmykali now? [y/N] " ans
  case "$ans" in
    y|Y)
      rm -rf pimpmykali/
      git clone https://github.com/Dewalt-arch/pimpmykali && cd pimpmykali
      warn "Launching the pimpmykali menu; choose 'N' for a new Kali VM."
      sudo ./pimpmykali.sh
      cd ..
      ok "pimpmykali finished"
      ;;
    *) warn "Skipped pimpmykali" ;;
  esac
}

main() {
  local do_tools=0 do_yam=0 do_pmk=0
  if [ $# -eq 0 ]; then do_tools=1; do_yam=1; do_pmk=1; fi
  for arg in "$@"; do
    case "$arg" in
      --all)        do_tools=1; do_yam=1; do_pmk=1 ;;
      --tools)      do_tools=1 ;;
      --yam)        do_yam=1 ;;
      --pimpmykali) do_pmk=1 ;;
      -h|--help)    usage; exit 0 ;;
      *) warn "Unknown option: $arg"; usage; exit 1 ;;
    esac
  done
  [ "$do_tools" = 1 ] && install_tools
  [ "$do_yam" = 1 ]   && install_yam
  [ "$do_pmk" = 1 ]   && run_pimpmykali
  ok "Done. See docs/lightdm-wallpaper.md for the login-screen wallpaper setup."
}

main "$@"
