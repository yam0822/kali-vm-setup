#!/usr/bin/env bash
# Pick a random wallpaper and copy it to the path LightDM reads for the login screen.
# Wire this into LightDM with docs/lightdm-wallpaper.md.

# Folder containing your wallpapers (CHANGE THIS to your actual path)
WALLPAPER_DIR="/home/yourusername/Pictures/Wallpapers"

# Static path LightDM will look at
TARGET_WALLPAPER="/usr/local/share/backgrounds/dynamic-login.jpg"

# Ensure the target directory exists
mkdir -p "$(dirname "$TARGET_WALLPAPER")"

# Find all jpg, jpeg, and png images in your folder
mapfile -d '' IMAGES < <(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" \) -print0 2>/dev/null)

# If images exist, pick a random one and copy it to the target path
if [ ${#IMAGES[@]} -gt 0 ]; then
    RANDOM_IMAGE="${IMAGES[RANDOM % ${#IMAGES[@]}]}"
    cp "$RANDOM_IMAGE" "$TARGET_WALLPAPER"
    # Ensure LightDM has permission to read the copied file
    chmod 644 "$TARGET_WALLPAPER"
fi
