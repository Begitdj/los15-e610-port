include device/lge/msm7x27a-common/BoardConfigCommon.mk

-include vendor/lge/e610/BoardConfigVendor.mk
TARGET_BOOTLOADER_BOARD_NAME := e610
BOARD_KERNEL_CMDLINE := androidboot.hardware=m4 androidboot.selinux=permissive androidboot.emmc=true panic=1
TARGET_KERNEL_CONFIG := cyanogenmod_m4_nonfc_defconfig
TARGET_RECOVERY_FSTAB := device/lge/e610/rootdir/root/fstab.m4
TARGET_OTA_ASSERT_DEVICE := E610,e610,E612,e612,E617,e617,m4

# eMMC /system partition size (600MB)
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 629575516
BOARD_CACHEIMAGE_PARTITION_SIZE := 134217728
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 12582912
