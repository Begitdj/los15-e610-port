ifeq ($(TARGET_BOOTLOADER_BOARD_NAME),e610)
include $(call first-makefiles-under,$(call my-dir))
include device/lge/msm7x27a-common/liblight/Android.mk
endif
