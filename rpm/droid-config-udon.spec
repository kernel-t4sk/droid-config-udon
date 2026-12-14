# SPDX-FileCopyrightText: Jolla Ltd.
# SPDX-FileCopyrightText: Johannes Meyer zum Alten Borgloh
# SPDX-License-Identifier: GPL-2.0-only
#
# droid-config-udon: Sailfish OS device configuration for OnePlus Ace 2 / 11R
# (udon; PHK110 and CPH2487), Android 16 / LineageOS 23.2 base (hybris-23.2).
# Checked out at $ANDROID_ROOT/hybris/droid-configs, with mer-hybris/droid-hal-configs
# at droid-configs-device.
#
# IMPORTANT: rpm expands macros in comments too. No comment in this file (or in
# the included patterns) may contain a percent sign; to disable a macro, delete
# its line instead of commenting it out.

%define device udon
%define vendor oneplus

%define vendor_pretty OnePlus
%define device_pretty Ace 2 / 11R

# Use droid-configs-device/sparse-16 on top of the base sparse.
%define android_version_major 16

# Community HW adaptations need this
%define community_adaptation 1

# Build droid-config-udon-out-of-image-files (flash.sh, flash-config.sh,
# flash-preflight.sh and READMEs).
%define out_of_image_files 1

# 6.74 inch, 1240x2772 (approx. 451 ppi). 451 / 200 -> 2.25.
%define pixel_ratio 2.25

Provides: usb-moded-configs
Obsoletes: usb-moded-defaults

Provides: ofono-configs
Obsoletes: ofono-configs-mer
Obsoletes: ofono-configs-binder

%define ofono_enable_plugins bluez5,hfp_ag_bluez5
%define ofono_disable_plugins bluez4,dun_gw_bluez4,hfp_ag_bluez4,hfp_bluez4,dun_gw_bluez5,hfp_bluez5

# binder-list, used by sparse-16 usr/bin/droid/wait_for_keymint
Requires: libgbinder-tools

%include droid-configs-device/droid-configs.inc
%include patterns/patterns-sailfish-device-adaptation-udon.inc
%include patterns/patterns-sailfish-device-configuration-udon.inc
