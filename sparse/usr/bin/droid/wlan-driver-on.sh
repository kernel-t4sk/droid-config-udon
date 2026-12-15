#!/bin/sh
# SPDX-FileCopyrightText: Johannes Meyer zum Alten Borgloh
# SPDX-License-Identifier: GPL-2.0-only
#
# Ensure persist wlan dir exists, ensure cnss fs_ready is signaled, enable WLAN via
# /dev/wlan, and wait for wlan0.

if [ -d /mnt/vendor/persist ]; then
    mkdir -p /mnt/vendor/persist/wlan 2>/dev/null || :
fi

n=0
while [ ! -e /dev/wlan ] && [ ! -e /sys/kernel/cnss/fs_ready ] && [ $n -lt 30 ]; do
    sleep 1
    n=$((n + 1))
done

if [ -e /sys/kernel/cnss/fs_ready ]; then
    echo 1 > /sys/kernel/cnss/fs_ready 2>/dev/null || :
fi

if [ -e /sys/class/net/wlan0 ]; then
    echo "wlan-driver-on: wlan0 is already present" >&2
    exit 0
fi

n=0
while [ ! -e /dev/wlan ] && [ ! -e /sys/class/net/wlan0 ] && [ $n -lt 15 ]; do
    sleep 1
    n=$((n + 1))
done

if [ -e /sys/class/net/wlan0 ]; then
    echo "wlan-driver-on: wlan0 is present" >&2
    exit 0
fi

if [ ! -e /dev/wlan ]; then
    echo "wlan-driver-on: /dev/wlan did not appear" >&2
    exit 1
fi

n=0
while [ ! -e /sys/class/net/wlan0 ] && [ $n -lt 30 ]; do
    echo ON > /dev/wlan 2>/dev/null || :
    [ -e /sys/class/net/wlan0 ] && break
    sleep 1
    n=$((n + 1))
done

if [ -e /sys/class/net/wlan0 ]; then
    echo "wlan-driver-on: wlan0 is present" >&2
else
    echo "wlan-driver-on: no wlan0 after 30 s" >&2
fi
