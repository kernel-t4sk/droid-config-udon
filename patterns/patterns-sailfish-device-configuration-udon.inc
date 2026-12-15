# SPDX-FileCopyrightText: Jolla Ltd.
# SPDX-FileCopyrightText: Johannes Meyer zum Alten Borgloh
# SPDX-License-Identifier: GPL-2.0-only
#
# Device configuration pattern for OnePlus Ace 2 / 11R (udon).
# This file is included by the spec: no percent sign in comments.

%package -n patterns-sailfish-device-configuration-udon
Summary: Jolla Configuration udon
Requires: patterns-sailfish-device-configuration-common-udon
Requires: patterns-sailfish-device-adaptation-udon

Requires: patterns-sailfish-cellular-apps
Requires: patterns-sailfish-device-tools

Requires: sailfish-content-graphics-z%{icon_res}

Requires: jolla-settings-networking-multisim
Requires: jolla-settings-system-flashlight

Requires: jolla-settings-accounts-extensions-3rd-party-all
Requires: patterns-sailfish-consumer-generic
Requires: geoclue-provider-mlsdb
Requires: mapplauncherd-booster-silica-qt5-media
Requires: jolla-keyboard-layout-chinese

# Phase 2 / M4 optional features (enable after M1-M3 bring-up is verified):
# - NFC UI: jolla-settings-system-nfc, nfcd-dbuslog-plugin, nfcd-mce-plugin
# - Waydroid: droid-config-udon-waydroid, waydroid-runner

%description -n patterns-sailfish-device-configuration-udon
Pattern with packages for udon configurations

%files -n patterns-sailfish-device-configuration-udon
