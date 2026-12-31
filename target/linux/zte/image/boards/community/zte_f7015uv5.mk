# SPDX-License-Identifier: GPL-2.0-only
#
# ZTE ZXHN F7015UV5-G (China Unicom non-Wi-Fi 10G GPON ONU, HW V3.0, vid=3, 133L):
#  - ZX279133X (dual Cortex-A53), 512 MiB DDR (no Wi-Fi, no WOE carveout),
#    256 MiB SPI-NAND with 3.5 MiB u-boot, 16 MiB bare FIT kernel @
#    0x01780000 + 215.5 MiB shared dynamic UBI @ 0x02780000, preserving all
#    factory boot/calibration/config partitions read-only plus top 1 MiB BBT.
#  - 1x 2.5G RTL8221B/RTL8226B (C45 @ MDIO0 PHY1) + 3x 1G + dual USB.
#  - Semtech GN28L97 GPON BOSA (bob_GN28L96_gpon.bin caldata), same as
#    the supported zte_f7015uv3b profile.
#
# Memory-only initial profile: IMAGES is intentionally empty until live
# TFTP/initramfs boot and zwrt-ppu-selftest --all (FAIL=0) are verified.

define Device/zte_f7015uv5
  $(Device/zte-xgpon-onu-nand-ubi)
  DEVICE_VENDOR := ZTE
  DEVICE_MODEL := ZXHN F7015UV5-G
  DEVICE_DTS := zx279133-zte-f7015uv5
  KERNEL_SIZE := 16384k
  SUPPORTED_DEVICES := zte,f7015uv5 zte,zxhn-f7015uv5 zte,f7015uv5g
  IMAGES :=
endef
TARGET_DEVICES += zte_f7015uv5
