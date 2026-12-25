# kali-vm-setup

One-shot provisioning for a **fresh Kali Linux VM** — the tools, tweaks, and login-screen setup I want
on every new machine, in a single script plus a few helpers.

## What it does
- Runs [**pimpmykali**](https://github.com/Dewalt-arch/pimpmykali) to fix the common issues on a newly
  imported Kali VM (optional, prompted).
- Installs a working toolset: `seclists`, `gobuster`, `exiftool`, `zsteg`, `stegseek`, `ksnip`,
  `flameshot`, and `btop`.
- Installs the [`yam`](https://github.com/yam0822/yam) cheatsheet tool.
- Ships an example [sxhkd keybindings](config/sxhkdrc) config.
- Sets up a [randomized LightDM login wallpaper](docs/lightdm-wallpaper.md).

## Quick start
```bash
git clone https://github.com/yam0822/kali-vm-setup && cd kali-vm-setup
chmod +x setup.sh
./setup.sh
```
Run it as your normal user (it calls `sudo` where needed). Use flags to pick what runs:

```bash
./setup.sh --all          # everything (default if no flags)
./setup.sh --tools        # just the package/tool installs
./setup.sh --yam          # just the yam tool
./setup.sh --pimpmykali   # just run pimpmykali
./setup.sh --help
```

## Layout
| Path | What |
|---|---|
| [`setup.sh`](setup.sh) | main installer |
| [`scripts/random-login-bg.sh`](scripts/random-login-bg.sh) | picks a random login-screen wallpaper |
| [`docs/lightdm-wallpaper.md`](docs/lightdm-wallpaper.md) | how to wire the wallpaper script into LightDM |
| [`config/sxhkdrc`](config/sxhkdrc) | example window/hotkey bindings |
| [`useful.txt`](useful.txt) | handy one-liners to keep on the box |

## Notes
- Tested on Kali Rolling. Package names assume Kali/Debian repositories.
- `btop` is installed via `snap`; the script installs `snapd` first.
- Nothing here is destructive on its own, but `pimpmykali` changes system settings — it is prompted, not
  automatic.
