#!/bin/sh
xrandr --output DP-0 --mode 1920x1080 --rate 360 --scale 1x1 --primary
xrandr --output DP-2 --mode 2560x1440 --rate 144 --left-of DP-0

systemctl --user import-environment DISPLAY XAUTHORITY
systemctl --user restart opentabletdriver.service
