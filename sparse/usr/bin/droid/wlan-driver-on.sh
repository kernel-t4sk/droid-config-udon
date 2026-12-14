#!/bin/sh
# SPDX-FileCopyrightText: Johannes Meyer zum Alten Borgloh
# SPDX-License-Identifier: GPL-2.0-only
#
# Wait for qcacld-3.0 wlan0 and enable WLAN driver via /dev/wlan.

n=0
while [ ! -e /sys/class/net/wlan0 ] && [ $n -lt 60 ]; do
    sleep 1
    n=$((n + 1))
done

if [ ! -e /dev/wlan ]; then
    echo "wlan-driver-on: /dev/wlan did not appear" >&2
    exit 1
fi
[ -e /sys/class/net/wlan0 ] || echo "wlan-driver-on: no wlan0 after 60 s, trying anyway" >&2

echo ON > /dev/wlan
