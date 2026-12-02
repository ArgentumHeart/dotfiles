#!/usr/bin/env bash

off="󰂲"
on="󰂯"
connected="󰂱"

if ! timeout 2 bluetoothctl show 2>/dev/null | grep -q 'Powered: yes'; then
    echo "$off"
elif [ -n "$(timeout 2 bluetoothctl devices Connected 2>/dev/null)" ]; then
    echo "$connected"
else
    echo "$on"
fi
