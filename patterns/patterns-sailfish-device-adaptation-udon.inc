# SPDX-FileCopyrightText: Jolla Ltd.
# SPDX-FileCopyrightText: Johannes Meyer zum Alten Borgloh
# SPDX-License-Identifier: GPL-2.0-only
#
# Device adaptation pattern for OnePlus Ace 2 / 11R (udon).
# This file is included by the spec: no percent sign in comments.

%package -n patterns-sailfish-device-adaptation-udon
Summary: Jolla HW Adaptation udon
Requires: droid-hal-udon
Requires: droid-hal-udon-img-boot
Requires: droid-hal-udon-img-recovery
# Keep droid-hal-udon-kernel-modules out of the pattern so mic uses "mic create loop"
# (root.img + home.img packed into LVM sailfish.img001); img-boot ships the modules.
Requires: droid-hal-udon-kernel-dtbo
Requires: droid-hal-udon-vendor_boot
Requires: droid-hal-udon-vendor_dlkm
Requires: droid-hal-udon-system_dlkm
Requires: droid-hal-udon-tools
Requires: droid-config-udon-sailfish
Requires: droid-config-udon-pulseaudio-settings
Requires: droid-config-udon-policy-settings
Requires: droid-config-udon-preinit-plugin
Requires: droid-config-udon-flashing
Requires: droid-config-udon-bluez5
Requires: droid-hal-version-udon

# Dynamic partitions in super (slot a)
Requires: parse-android-dynparts
Requires: device-mapper

# For suspend to work with Wi-Fi enabled on Qualcomm qcacld-3.0
Requires: sailfish-connman-plugin-suspend

# Hybris graphics stack
Requires: libhybris-libEGL
Requires: libhybris-libGLESv2
Requires: libhybris-libwayland-egl

# Sensors: AIDL ISensors multihal via sensorfw binder backend
Requires: sensorfw-qt5
Requires: hybris-libsensorfw-qt5-binder >= 0.15.2

# Bluetooth (CONFIG_BT_HCIVHCI=m loaded via modules-load.d)
Requires: bluebinder

# Telephony: HIDL IRadio 1.6 (slot1/slot2) + AIDL QTI IMS
Requires: ofono-binder-plugin
Requires: ofono-binder-plugin-ext-qti >= 0.1.1
Requires: dummy_netd

# Haptics: native vibrator plugin (ngfd-plugin-binder-vibrator is not in Jolla 5.1/5.2 repos)
Requires: ngfd-plugin-native-vibrator
Requires: libngf-qt5-qtfeedback

# Touchscreen / input
Requires: qt5-plugin-generic-evdev

# Audio: audio.primary.taro.so -> audio.hidl_compat.default.so (Halium A16 AIDL wrapper)
Requires: pulseaudio-modules-droid
Requires: pulseaudio-modules-droid-hidl
Requires: droid-bthelper >= 0.3.0
Requires: audiosystem-passthrough-dummy-af
Requires: qt5-qtmultimedia-plugin-mediaservice-gstmediacapture

# Display / Wayland
Requires: qt5-qtwayland-wayland_egl
Requires: qt5-qpa-hwcomposer-plugin
Requires: qtscenegraph-adaptation

# Camera / hardware video codecs via droidmedia
Requires: gstreamer1.0-droid
Obsoletes: gmp-droid

# USB & RF
Requires: usb-moded
Requires: rfkill

# GPS: AIDL IGnss
Requires: geoclue-provider-hybris-binder >= 0.3.1

# Phase 2 / M4 optional features (enable after M1-M3 bring-up is verified):
# - NFC: nfcd-binder-plugin, libncicore >= 1.2.0
# - Optical UDFPS fingerprint: sailfish-fpd-community / custom UDFPS bridge
# - Home LUKS encryption: sailfish-device-encryption

%description -n patterns-sailfish-device-adaptation-udon
Pattern with packages for udon HW Adaptation

%files -n patterns-sailfish-device-adaptation-udon
