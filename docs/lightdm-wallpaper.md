# Randomized LightDM Login Wallpaper

Make the Kali login screen show a random image from a folder each time it loads.

## Step 1 — Install the randomizer script
Copy the script and edit `WALLPAPER_DIR` inside it to your wallpaper folder:
```bash
sudo cp scripts/random-login-bg.sh /usr/local/bin/random-login-bg.sh
sudo nano /usr/local/bin/random-login-bg.sh     # set WALLPAPER_DIR
sudo chmod +x /usr/local/bin/random-login-bg.sh
```

## Step 2 — Run it before the greeter draws
```bash
sudo nano /etc/lightdm/lightdm.conf
```
Under `[Seat:*]`, uncomment `display-setup-script` and point it at the script:
```ini
display-setup-script=/usr/local/bin/random-login-bg.sh
```

## Step 3 — Point the greeter at the generated image
Generate the first image, then set it as the greeter background:
```bash
sudo /usr/local/bin/random-login-bg.sh
sudo nano /etc/lightdm/lightdm-gtk-greeter.conf
```
```ini
[greeter]
background = /usr/local/share/backgrounds/dynamic-login.jpg
```
(If the `background` line doesn't exist, add it under the `[greeter]` header.)

## Step 4 — Verify permissions
The script runs as root, so it needs to read your wallpaper folder:
```bash
chmod 755 /home/yourusername/Pictures/Wallpapers
chmod 644 /home/yourusername/Pictures/Wallpapers/*
```

Log out (or reboot) and the login screen should show a random wallpaper.
