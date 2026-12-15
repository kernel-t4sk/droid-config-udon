#!/bin/sh
# SPDX-FileCopyrightText: Jolla Ltd.
# SPDX-License-Identifier: GPL-2.0-only
#
# Device override for OnePlus Ace 2 / 11R (udon): include ueventd.oplus.rc
# firmware_directories so sysfs fallback loads qca6490 BDF (/odm/etc/wifi/)
# and persist display/wifi calibration files.

FIRMWARE_FOLDERS="/mnt/vendor/persist/copy/ /odm/etc/wifi/ /mnt/vendor/persist/ /mnt/vendor/persist/display/ /system/etc/firmware/ /odm/firmware/ /vendor/firmware/ /firmware/image/ /vendor/firmware_mnt/image/"

log() {
    logger -p daemon.info -t firmware "$@"
}

log "Attempting to load firmware $FIRMWARE for $DEVPATH"

if [ -e "/sys$DEVPATH/loading" ]; then
    for folder in $FIRMWARE_FOLDERS; do
        if [ -e "$folder/$FIRMWARE" ]; then
            log "Loading firmware $folder/$FIRMWARE"

            echo 1 > "/sys$DEVPATH/loading"
            cat "$folder/$FIRMWARE" > "/sys$DEVPATH/data"
            echo 0 > "/sys$DEVPATH/loading"

            log "Loaded firmware $FIRMWARE"
            exit 0
        fi
    done

    log "Failed to find firmware $FIRMWARE for $DEVPATH"
    printf -- '-1\n' > "/sys$DEVPATH/loading"
    exit 1
else
    log "Failed to find /sys$DEVPATH/loading, could not load $FIRMWARE."
    exit 1
fi
