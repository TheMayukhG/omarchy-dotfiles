#!/bin/bash

BORDER=$(hyprctl -j getoption general:border_size | jq '.int')

if [ "$BORDER" -eq 0 ]; then
    hyprctl keyword general:border_size 2
else
    hyprctl keyword general:border_size 0
fi
