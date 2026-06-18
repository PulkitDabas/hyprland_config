#!/bin/bash

# Define the visual menu layout using Rofi
CHOSEN=$(echo -e "  Lock\n󰤄  Suspend\n󰜉  Reboot\n  Power Off\n󰗼  Log Out" | rofi -dmenu -p "System Session:")

case "$CHOSEN" in
    "  Lock")
        # If you have hyprlock or swaylock installed
        command -v hyprlock >/dev/null && hyprlock || swaylock
        ;;
    "󰤄  Suspend")
        systemctl suspend
        ;;
    "󰜉  Reboot")
        systemctl reboot
        ;;
    "  Power Off")
        systemctl poweroff
        ;;
    "󰗼  Log Out")
        hyprctl dispatch exit
        ;;
esac
