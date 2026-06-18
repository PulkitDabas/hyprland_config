#!/bin/bash

FILE="/tmp/cava.out"
BAR="▁▂▃▄▅▆▇█"
FIXED_BARS=8

while [ ! -p "$FILE" ]; do
    sleep 0.2
done

# read from FIFO directly
while read -r line < "$FILE"; do

    [[ -z "$line" || "$line" == "Full" ]] && continue

    output=""

    IFS=';' read -ra vals <<< "$line"

    for v in "${vals[@]}"; do
        [[ -z "$v" ]] && continue
        output+="${BAR:$v:1}"
    done

    echo "{\"text\":\"$output\"}"
done
