#!/bin/bash

config_file="/tmp/quickshell_cava_config"

cat > "$config_file" <<EOF
[general]
bars = 16
framerate = 30

[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 100
EOF

exec cava -p "$config_file"
