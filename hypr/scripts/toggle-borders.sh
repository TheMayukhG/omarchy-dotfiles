#!/bin/bash

CURRENT=$(hyprctl getoption general:border_size -j | jq '.int')

if [ "$CURRENT" -eq 0 ]; then
    # Restore normal mode
    hyprctl keyword general:border_size 2
    hyprctl keyword general:gaps_in 5
    hyprctl keyword general:gaps_out 10

    pgrep -x waybar >/dev/null || waybar &
else
    # Focus mode
    hyprctl keyword general:border_size 0
    hyprctl keyword general:gaps_in 0
    hyprctl keyword general:gaps_out 0

    pkill -x waybar
fi