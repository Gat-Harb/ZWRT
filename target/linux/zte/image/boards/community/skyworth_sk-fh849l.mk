# SPDX-License-Identifier: GPL-2.0-only
#
# Skyworth SK-FH849L (China Mobile FTTR Wi-Fi 6 main ONU, vid=0x24):
#  - ZX279133 (133s, dual Cortex-A53), 512 MiB DDR with a dedicated 32 MiB
#    Wi-Fi WOE offload region @ 0x93000000, 256 MiB SPI-NAND (Winbond).
#  - 2 MiB `boot` (vendor Stage-2 loader + ZWRT U-Boot slots A/B), a 35 MiB
#    raw FIT `kernel` slot @ 0x02500000, and a 35 MiB shared dynamic UBI
#    @ 0x00200000 (reclaimed OEM kernel0 span: 4 MiB FIT + 16 MiB squashfs
#    rootfs + padding).
#  - `others` / `parameter tags` / `usercfg` / `middleware` / `wlan` are kept
#    read-only in place for UpModeInfo, MAC/PON SN and BOSA + Wi-Fi (0x7916
#    4 KiB EEPROM) calibration.
#  - 1x 2.5G RTL8221B-VB-CG (C45 @ MDIO1 PHY5) + 3x 1G + dual USB 3.1 and a
#    MediaTek MT7916AN DBDC Wi-Fi 6 (dual PCIe HIF) driven by OpenWrt native
#    mac80211/mt76.
#  - Adaptive XG-PON/GPON/XGS-PON/1G-EPON/10G-EPON optical interface on
#    &pon_i2c with multi-BOSA auto-probe (same scheme as the sibling boards).
#
# Flash from a running ZWRT with sysupgrade, or through the ZWRT U-Boot
# failsafe web UI / raw write of the FIT `kernel` slot.

define Device/skyworth_sk-fh849l
  $(Device/zte-xgpon-onu-nand-ubi)
  DEVICE_VENDOR := Skyworth
  DEVICE_MODEL := SK-FH849L
  DEVICE_DTS := zx279133-skyworth-sk-fh849l
  KERNEL_SIZE := 35840k
  DEVICE_PACKAGES += \
	kmod-mt7915e \
	kmod-mt7916-firmware \
	wpad-openssl \
	zte-wlan-caldata \
	$(ZTE_WIFI_MESH_PACKAGES)
  SUPPORTED_DEVICES := skyworth,sk-fh849l
endef
TARGET_DEVICES += skyworth_sk-fh849l
