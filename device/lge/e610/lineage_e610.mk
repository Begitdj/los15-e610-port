$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)
$(call inherit-product, build/make/target/product/go_defaults_512.mk)
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

DEVICE_PACKAGE_OVERLAYS += device/lge/e610/overlay

PRODUCT_COPY_FILES += \
    device/lge/e610/rootdir/root/fstab.m4:root/fstab.m4 \
    device/lge/e610/rootdir/root/init.m4.rc:root/init.m4.rc \
    device/lge/e610/rootdir/root/ueventd.m4.rc:root/ueventd.m4.rc \
    device/lge/msm7x27a-common/rootdir/root/init.lge-shared.rc:root/init.lge-shared.rc \
    device/lge/msm7x27a-common/rootdir/root/init.lge.usb.rc:root/init.lge.usb.rc \
    device/lge/msm7x27a-common/manifest.xml:system/vendor/manifest.xml \
    frameworks/native/data/etc/go_handheld_core_hardware.xml:system/etc/permissions/handheld_core_hardware.xml

PRODUCT_PACKAGES += \
    android.hardware.graphics.allocator@2.0-impl \
    android.hardware.graphics.allocator@2.0-service \
    android.hardware.graphics.composer@2.1-impl \
    android.hardware.graphics.mapper@2.0-impl \
    android.hardware.memtrack@1.0-impl \
    android.hardware.keymaster@3.0-impl \
    android.hardware.light@2.0-impl \
    android.hardware.power@1.0-impl \
    android.hardware.usb@1.0-service.basic \
    copybit.msm7x27a \
    gralloc.msm7x27a \
    hwcomposer.msm7x27a \
    memtrack.msm7x27a \
    nullwebview

PRODUCT_COPY_FILES += \
    vendor/lge/msm7x27a-common/proprietary/vendor/lib/libsc-a2xx.so:system/vendor/lib/libsc-a2xx.so \
    vendor/lge/msm7x27a-common/proprietary/vendor/lib/libadreno_utils.so:system/vendor/lib/libadreno_utils.so \
    vendor/lge/msm7x27a-common/proprietary/vendor/lib/libgsl.so:system/vendor/lib/libgsl.so \
    vendor/lge/msm7x27a-common/proprietary/vendor/lib/egl/libEGL_adreno.so:system/vendor/lib/egl/libEGL_adreno.so \
    vendor/lge/msm7x27a-common/proprietary/vendor/lib/egl/libGLESv1_CM_adreno.so:system/vendor/lib/egl/libGLESv1_CM_adreno.so \
    vendor/lge/msm7x27a-common/proprietary/vendor/lib/egl/libGLESv2_adreno.so:system/vendor/lib/egl/libGLESv2_adreno.so \
    vendor/lge/msm7x27a-common/proprietary/vendor/lib/egl/eglsubAndroid.so:system/vendor/lib/egl/eglsubAndroid.so

PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=160 \
    ro.opengles.version=131072 \
    ro.config.low_ram=true \
    persist.graphics.vulkan.disable=true \
    ro.zygote.disable_gl_preload=true \
    config.disable_atlas=true \
    debug.sf.hw=1 \
    debug.sf.no_hw_vsync=1 \
    debug.composition.type=dyn \
    debug.gr.numframebuffers=2 \
    ro.setupwizard.enable_bypass=1 \
    dalvik.vm.heapstartsize=5m \
    dalvik.vm.heapgrowthlimit=48m \
    dalvik.vm.heapsize=128m \
    ro.product.model=LG-E610 \
    ro.product.device=e610 \
    ro.adb.secure=0 \
    persist.sys.usb.config=mtp,adb

PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
    sys.usb.ffs.aio_compat=1

PRODUCT_NAME := lineage_e610
PRODUCT_DEVICE := e610
PRODUCT_BRAND := LGE
PRODUCT_MODEL := LG-E610
PRODUCT_MANUFACTURER := LGE
