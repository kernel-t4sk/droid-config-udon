#!/bin/sh
# SPDX-FileCopyrightText: Johannes Meyer zum Alten Borgloh
# SPDX-License-Identifier: GPL-2.0-only
#
# Prepare the configfs USB gadget for usb-moded on udon (a600000.dwc3).

PATH=/usr/sbin:/usr/bin:/sbin:/bin
G=/config/usb_gadget/g1

n=0
while ! mountpoint -q /config && [ $n -lt 10 ]; do
    sleep 1
    n=$((n + 1))
done
if ! mountpoint -q /config; then
    mkdir -p /config
    mount -t configfs none /config || exit 1
fi

for d in "$G" "$G/strings/0x409" "$G/configs/b.1" "$G/configs/b.1/strings/0x409"; do
    [ -d "$d" ] || mkdir -m 0770 "$d" || exit 1
done
echo 900 > "$G/configs/b.1/MaxPower" 2>/dev/null || :
echo high-speed > "$G/max_speed" 2>/dev/null || :

UDC=/sys/class/udc/a600000.dwc3
GLUE_MODE=/sys/bus/platform/devices/a600000.ssusb/mode
PSY=/sys/class/power_supply/usb
n=0
g=0
while [ ! -e "$UDC" ] && [ $n -lt 30 ]; do
    [ "$(cat "$GLUE_MODE" 2>/dev/null)" = host ] && break
    if [ -e "$PSY" ]; then
        g=$((g + 1))
        [ $g -gt 3 ] && break
    fi
    sleep 1
    n=$((n + 1))
done
role=$(cat "$GLUE_MODE" 2>/dev/null)
typec=$(ls /sys/class/typec 2>/dev/null | tr '\n' ' ')
if [ -e "$UDC" ]; then
    echo "usb-moded-configfs-setup: UDC a600000.dwc3 present after $n s (glue mode '$role'; typec: $typec)" >&2
elif [ "$role" = host ]; then
    echo "usb-moded-configfs-setup: glue in host mode (OTG); not forcing peripheral" >&2
else
    if [ -e "$GLUE_MODE" ]; then
        echo -n peripheral > "$GLUE_MODE" 2>/dev/null || :
        i=0
        while [ ! -e "$UDC" ] && [ $i -lt 50 ]; do
            sleep 0.1
            i=$((i + 1))
        done
    fi
    if [ -e "$UDC" ]; then
        echo "usb-moded-configfs-setup: forced $GLUE_MODE to peripheral; UDC a600000.dwc3 present" >&2
    else
        echo "usb-moded-configfs-setup: no UDC a600000.dwc3 after $n s (glue mode '$role'; typec: $typec)" >&2
    fi
fi

n=0
while [ ! -e "$PSY" ] && [ $n -lt 30 ]; do
    sleep 1
    n=$((n + 1))
done
[ -e "$PSY" ] || echo "usb-moded-configfs-setup: no $PSY after 30 s; usb-moded retry check will wait" >&2

exit 0
