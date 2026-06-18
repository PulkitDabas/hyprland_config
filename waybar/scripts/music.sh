#!/bin/bash

status=$(playerctl status 2>/dev/null)

if [ "$status" = "Playing" ] || [ "$status" = "Paused" ]; then
    text=$(playerctl metadata --format '{{artist}} - {{title}}')

    text="󰎈  $text"

    width=35
    padding="     "
    scroll="${text}${padding}"

    offset=$(( $(date +%s) % ${#scroll} ))

    echo "${scroll:$offset:$width}"
else
    echo "Hello Moosic"
fi