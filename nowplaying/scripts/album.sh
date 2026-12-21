#!/bin/bash

album=$(playerctl -p "$album" metadata album 2>/dev/null)

if [ -n "$album" ]; then
    echo "$album"
    exit 0
fi
