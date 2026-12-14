# SPDX-FileCopyrightText: Johannes Meyer zum Alten Borgloh
# SPDX-License-Identifier: GPL-2.0-only
#
# Flash configuration for OnePlus Ace 2 / 11R (udon; PHK110, CPH2487).

export FASTBOOT_BIN_NAME

VALID_PRODUCTS=(
"udon"
"taro"
"OP5913L1"
"OP5961L1"
"PHK110"
"CPH2487"
)

FLASH_OPS=(
"getvar_fail_if secure yes"
"run fastboot --set-active=a"
"run ./flash-preflight.sh --reboot-fastboot"
"flash_dont_fail vendor_dlkm_a vendor_dlkm.img"
"flash_dont_fail system_dlkm_a system_dlkm.img"
"flash userdata sailfish.img001"
"run fastboot reboot bootloader"
"flash_dont_fail boot_a hybris-boot.img"
"flash vendor_boot_a vendor_boot.img"
"flash dtbo_a dtbo.img"
"run fastboot --set-active=a"
)

GETVAR_ERROR_secure="
The bootloader reports secure=yes: unlock the bootloader and install
LineageOS 23.2 (Android 16) for udon on slot a first (see flashing-README.txt).
If already in fastbootd, run 'fastboot reboot bootloader' and retry ./flash.sh.
"

FLASH_COMPLETED_MESSAGE="
Flashing completed. Run 'fastboot reboot' (first boot resizes LVM root and home
volumes and takes longer than later boots).
"
