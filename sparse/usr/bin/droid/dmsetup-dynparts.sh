#!/bin/sh
# SPDX-FileCopyrightText: Johannes Meyer zum Alten Borgloh
# SPDX-License-Identifier: GPL-2.0-only
#
# Map logical partitions of "super" (slot a) via device-mapper for udon.

PATH=/usr/sbin:/usr/bin:/sbin:/bin

SUPER=/dev/disk/by-partlabel/super
FALLBACK=/dev/sda6

log() {
    echo "dmsetup-dynparts: $*"
}

if [ ! -b "$SUPER" ]; then
    log "$SUPER missing, using $FALLBACK"
    SUPER=$FALLBACK
fi

if [ ! -b "$SUPER" ]; then
    log "no super block device found"
    exit 1
fi

if dmsetup info dynpart-system_a >/dev/null 2>&1; then
    log "dynamic partitions already mapped"
    exit 0
fi

TABLE="$(parse-android-dynparts "$SUPER")"
if [ -z "$TABLE" ]; then
    log "parse-android-dynparts found no partitions on $SUPER"
    exit 1
fi

dmsetup create --concise "$TABLE" || exit 1

missing=
for p in system system_ext product vendor vendor_dlkm system_dlkm odm; do
    dmsetup info "dynpart-${p}_a" >/dev/null 2>&1 || missing="$missing ${p}_a"
done
if [ -n "$missing" ]; then
    log "missing in super (slot a):$missing"
    exit 1
fi

log "mapped the logical partitions of $SUPER"
exit 0
