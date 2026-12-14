= SAILFISH OS FOR ONEPLUS ACE 2 / 11R (udon) - FLASHING =

Unofficial community port. Supported models: PHK110 (Ace 2), CPH2487 (11R).

Flashing erases userdata and replaces slot a boot_a, vendor_boot_a, dtbo_a,
vendor_dlkm_a and system_dlkm_a.

= PREREQUISITES =

1. Unlocked bootloader.
2. LineageOS 23.2 (Android 16) for udon installed on SLOT A with all 7 logical
   partitions in super (system_a, system_ext_a, product_a, vendor_a,
   vendor_dlkm_a, system_dlkm_a, odm_a), booted once so Virtual A/B merge
   completes, and vbmeta verification disabled.
3. Keep a backup of the matching LineageOS boot.img, vendor_boot.img, dtbo.img,
   vendor_dlkm.img and system_dlkm.img to restore Android or re-enter fastbootd.

= FLASHING =

1. Boot into bootloader fastboot mode.
2. Run: ./flash.sh (or ./flash.sh --fastboot /path/to/fastboot).
   The script enters fastbootd to flash vendor_dlkm_a, system_dlkm_a and
   userdata (sailfish.img001), then returns to bootloader to flash boot_a,
   vendor_boot_a and dtbo_a.
