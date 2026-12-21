#!/bin/bash

artist=$(playerctl -p "$player" metadata artist 2>/dev/null)

if [ -n "$artist" ]; then
    echo "$artist"
    exit 0
fi
