#!/usr/bin/env bash
url=$(playerctl metadata mpris:artUrl 2>/dev/null)
if [[ "$url" == file://* ]]; then
    cp "${url#file://}" /tmp/quickshell_art.png
elif [[ "$url" == http* ]]; then
    curl -s "$url" -o /tmp/quickshell_art.png
fi
