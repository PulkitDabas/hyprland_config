#!/bin/bash

# Directory containing your wallpapers
WALLPAPER_DIR="$HOME/Pictures/Wallpapers"
INDEX_FILE="/tmp/current_wallpaper_index"

# Find all images and sort them alphabetically
mapfile -t WALLPAPERS < <(find "$WALLPAPER_DIR" -type f \( -name "*.jpg" -o -name "*.jpeg" -o -name "*.png" -o -name "*.webp" \) | sort)

# Safety check: exit if folder is empty
if [ ${#WALLPAPERS[@]} -eq 0 ]; then
    echo "No wallpapers found in $WALLPAPER_DIR"
    exit 1
fi

# Determine the next wallpaper index
if [ -f "$INDEX_FILE" ]; then
    CURRENT_INDEX=$(cat "$INDEX_FILE")
    NEXT_INDEX=$(( (CURRENT_INDEX + 1) % ${#WALLPAPERS[@]} ))
else
    NEXT_INDEX=0
fi

# Target wallpaper path
NEXT_WALLPAPER="${WALLPAPERS[$NEXT_INDEX]}"
echo "$NEXT_INDEX" > "$INDEX_FILE"

# 1. Run pywal16 to generate the new color palette
wal -i "$NEXT_WALLPAPER" --backend wal

# 2. Update hyprpaper dynamically
# Get a list of all your active monitors
MONITORS=$(hyprctl monitors | grep "Monitor" | awk '{print $2}')

# Preload the new wallpaper into memory
hyprctl hyprpaper preload "$NEXT_WALLPAPER"

# Apply the wallpaper to all detected monitors
for MON in $MONITORS; do
    hyprctl hyprpaper wallpaper "$MON,$NEXT_WALLPAPER"
done

# Free up RAM by unloading inactive wallpapers
hyprctl hyprpaper unload all

# 3. Update Hyprland window borders instantly using pywal colors
COLOR1=$(sed -n '2p' ~/.cache/wal/colors)
COLOR2=$(sed -n '3p' ~/.cache/wal/colors)

# Convert hex formatting (#RRGGBB to 0xffRRGGBB) for Hyprland
HEX1="0xff${COLOR1/\#/}"
HEX2="0xff${COLOR2/\#/}"

# Apply active border colors dynamically with a gradient layout
hyprctl keyword general:col.active_border "$HEX1 $HEX2 45deg"


wal-telegram -g
