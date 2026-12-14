#!/bin/sh
# SPDX-FileCopyrightText: Johannes Meyer zum Alten Borgloh
# SPDX-License-Identifier: GPL-2.0-only
#
# Pre-flight check for flashing Sailfish OS on OnePlus Ace 2 / 11R (udon).

FB=${FASTBOOT_BIN_NAME:-fastboot}
case $FB in
    */*) ;;
    *)
        if ! command -v "$FB" >/dev/null 2>&1 && [ -x "./$FB" ]; then
            FB=./$FB
        fi
        ;;
esac

fail() {
    echo
    echo "PRE-FLIGHT CHECK FAILED: $1"
    shift
    for line in "$@"; do
        echo "$line"
    done
    echo
    echo "No partition has been written. Return to bootloader and re-run ./flash.sh."
    echo
    exit 1
}

if ! command -v "$FB" >/dev/null 2>&1; then
    fail "fastboot binary '$FB' not found."
fi

if [ -z "$ANDROID_SERIAL" ]; then
    n=$("$FB" devices 2>/dev/null | grep -c .)
    if [ "$n" -ne 1 ]; then
        fail "$n fastboot devices are connected; set ANDROID_SERIAL."
    fi
fi

if timeout --foreground 1 true 2>/dev/null; then
    TIMEOUT="timeout --foreground"
elif command -v timeout >/dev/null 2>&1; then
    TIMEOUT=timeout
else
    TIMEOUT=
fi

fb_timeout() {
    t=$1
    shift
    if [ -n "$TIMEOUT" ]; then
        $TIMEOUT "$t" "$FB" "$@"
    else
        "$FB" "$@"
    fi
}

getvar() {
    fb_timeout 10 getvar "$1" 2>&1 | sed -n "s/^$1: *//p" | head -n 1 | tr -d '\r'
}

if [ "$1" = "--reboot-fastboot" ]; then
    echo ">> $FB reboot fastboot"
    fb_timeout 90 reboot fastboot
    rc=$?
    if [ $rc -eq 124 ]; then
        fail "Timed out waiting for fastbootd (90s)." \
             "If Sailfish OS is already in boot_a, flash LineageOS boot_a, vendor_boot_a and dtbo_a first."
    elif [ $rc -ne 0 ]; then
        echo "Waiting up to 60 seconds for fastbootd..."
        end=$(($(date +%s) + 60))
        until [ "$(getvar is-userspace)" = "yes" ] || [ "$(date +%s)" -ge $end ]; do
            sleep 1
        done
    fi
fi

v=$(getvar is-userspace)
echo "<< is-userspace: $v"
[ "$v" = "yes" ] || fail "Not in fastbootd (is-userspace: '$v')."

v=$(getvar current-slot)
echo "<< current-slot: $v"
[ "$v" = "a" ] || fail "current-slot is '$v', expected 'a'."

v=$(getvar snapshot-update-status)
echo "<< snapshot-update-status: $v"
[ "$v" = "none" ] || fail "Virtual A/B merge is active (snapshot-update-status: '$v'). Boot LineageOS briefly to finish merging."

for part in vendor_dlkm_a system_dlkm_a; do
    v=$(getvar "is-logical:$part")
    echo "<< is-logical:$part: $v"
    [ "$v" = "yes" ] || fail "$part is not a logical partition on slot a."
done

exit 0
