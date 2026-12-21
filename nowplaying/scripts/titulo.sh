#!/bin/bash
for player in $(playerctl -l 2>/dev/null); do
    status=$(playerctl -p "$player" status 2>/dev/null)

    if [ "$status" = "Playing" ] || [ "$status" = "Paused" ]; then
        title=$(playerctl -p "$player" metadata title 2>/dev/null)

        if [ -n "$title" ]; then
            echo "$title"
            exit 0
        fi
    fi
done
