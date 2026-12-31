# Dalvik/ART & dexopt overrides MUST come before go_defaults_512.mk (first property wins)
PRODUCT_PROPERTY_OVERRIDES += \
    dalvik.vm.heapstartsize=5m \
    dalvik.vm.heapgrowthlimit=48m \
    dalvik.vm.heapsize=128m \
    dalvik.vm.heaptargetutilization=0.75 \
    dalvik.vm.heapminfree=512k \
    dalvik.vm.heapmaxfree=2m \
    dalvik.vm.dex2oat-Xms=32m \
    dalvik.vm.dex2oat-Xmx=192m \
    dalvik.vm.dex2oat-threads=1 \
    dalvik.vm.boot-dex2oat-threads=1 \
    dalvik.vm.image-dex2oat-threads=1 \
    dalvik.vm.dex2oat-filter=quicken \
    pm.dexopt.boot=verify \
    pm.dexopt.first-boot=quicken \
    pm.dexopt.install=quicken \
    pm.dexopt.bg-dexopt=quicken \
    pm.dexopt.shared=quicken

$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)
$(call inherit-product, build/make/target/product/go_defaults_512.mk)
$(call inherit-product, vendor/lineage/config/common_mini.mk)

DEVICE_PACKAGE_OVERLAYS += device/lge/e610/overlay

PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := mdpi

# Rootdir, fstab, manifest, audio policy, and permissions (no BT/sensors)
PRODUCT_COPY_FILES += \
    device/lge/e610/rootdir/root/fstab.m4:root/fstab.m4 \
    device/lge/e610/rootdir/root/init.m4.rc:root/init.m4.rc \
    device/lge/e610/rootdir/root/ueventd.m4.rc:root/ueventd.m4.rc \
    device/lge/msm7x27a-common/rootdir/root/init.lge-shared.rc:root/init.lge-shared.rc \
    device/lge/msm7x27a-common/rootdir/root/init.lge.usb.rc:root/init.lge.usb.rc \
    device/lge/msm7x27a-common/manifest.xml:system/vendor/manifest.xml \
    device/lge/msm7x27a-common/rootdir/system/etc/audio_policy.conf:system/etc/audio_policy.conf \
    device/lge/e610/permissions/handheld_core_hardware.xml:system/etc/permissions/handheld_core_hardware.xml \
    frameworks/native/data/etc/android.hardware.wifi.xml:system/etc/permissions/android.hardware.wifi.xml \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.xml:system/etc/permissions/android.hardware.touchscreen.multitouch.xml

# Keylayouts
PRODUCT_COPY_FILES += \
    device/lge/e610/rootdir/system/usr/keylayout/m4_keypad.kl:system/usr/keylayout/m4_keypad.kl \
    device/lge/e610/rootdir/system/usr/keylayout/touch_mcs8000.kl:system/usr/keylayout/touch_mcs8000.kl \
    device/lge/msm7x27a-common/rootdir/system/usr/keylayout/7k_handset.kl:system/usr/keylayout/7k_handset.kl \
    device/lge/msm7x27a-common/rootdir/system/usr/keylayout/7x27a_kp.kl:system/usr/keylayout/7x27a_kp.kl

# Wi-Fi (WCN1314 Volans module, firmware, and supplicant config)
PRODUCT_COPY_FILES += \
    device/lge/msm7x27a-common/wlan/wlan.ko:system/lib/modules/wlan.ko \
    device/lge/msm7x27a-common/wlan/firmware/WCN1314_qcom_wlan_nv.bin:system/etc/firmware/wlan/volans/WCN1314_qcom_wlan_nv.bin \
    device/lge/msm7x27a-common/wlan/firmware/WCN1314_qcom_fw.bin:system/etc/firmware/wlan/volans/WCN1314_qcom_fw.bin \
    device/lge/msm7x27a-common/wlan/firmware/WCN1314_cfg.dat:system/etc/firmware/wlan/volans/WCN1314_cfg.dat \
    device/lge/msm7x27a-common/wlan/firmware/WCN1314_qcom_cfg.ini:system/etc/firmware/wlan/volans/WCN1314_qcom_cfg.ini \
    device/lge/msm7x27a-common/wlan/firmware/WCN1314_qcom_wlan_nv.bin:system/vendor/firmware/wlan/volans/WCN1314_qcom_wlan_nv.bin \
    device/lge/msm7x27a-common/wlan/firmware/WCN1314_qcom_fw.bin:system/vendor/firmware/wlan/volans/WCN1314_qcom_fw.bin \
    device/lge/msm7x27a-common/wlan/firmware/WCN1314_cfg.dat:system/vendor/firmware/wlan/volans/WCN1314_cfg.dat \
    device/lge/msm7x27a-common/wlan/firmware/WCN1314_qcom_cfg.ini:system/vendor/firmware/wlan/volans/WCN1314_qcom_cfg.ini \
    device/lge/msm7x27a-common/rootdir/system/etc/wifi/wpa_supplicant.conf:system/etc/wifi/wpa_supplicant.conf \
    device/lge/msm7x27a-common/rootdir/system/etc/wifi/wpa_supplicant_overlay.conf:system/etc/wifi/wpa_supplicant_overlay.conf

# HALs & system packages
PRODUCT_PACKAGES += \
    android.hardware.audio@2.0-impl \
    android.hardware.audio.effect@2.0-impl \
    android.hardware.graphics.allocator@2.0-impl \
    android.hardware.graphics.allocator@2.0-service \
    android.hardware.graphics.composer@2.1-impl \
    android.hardware.graphics.mapper@2.0-impl \
    android.hardware.memtrack@1.0-impl \
    android.hardware.keymaster@3.0-impl \
    android.hardware.light@2.0-impl \
    android.hardware.power@1.0-impl \
    android.hardware.usb@1.0-service.basic \
    android.hardware.wifi@1.0-service \
    wpa_supplicant \
    libwpa_client \
    wificond \
    hostapd \
    copybit.msm7x27a \
    gralloc.msm7x27a \
    hwcomposer.msm7x27a \
    lights.msm7x27a \
    memtrack.msm7x27a \
    LatinIME \
    e610_debloat \
    libwebviewchromium_loader \
    libwebviewchromium_plat_support \
    nullwebview

# Adreno 200 EGL/GLES proprietary blobs & firmware
PRODUCT_COPY_FILES += \
    vendor/lge/msm7x27a-common/proprietary/vendor/lib/libsc-a2xx.so:system/vendor/lib/libsc-a2xx.so \
    vendor/lge/msm7x27a-common/proprietary/vendor/lib/libadreno_utils.so:system/vendor/lib/libadreno_utils.so \
    vendor/lge/msm7x27a-common/proprietary/vendor/lib/libgsl.so:system/vendor/lib/libgsl.so \
    vendor/lge/msm7x27a-common/proprietary/vendor/lib/egl/libEGL_adreno.so:system/vendor/lib/egl/libEGL_adreno.so \
    vendor/lge/msm7x27a-common/proprietary/vendor/lib/egl/libGLESv1_CM_adreno.so:system/vendor/lib/egl/libGLESv1_CM_adreno.so \
    vendor/lge/msm7x27a-common/proprietary/vendor/lib/egl/libGLESv2_adreno.so:system/vendor/lib/egl/libGLESv2_adreno.so \
    vendor/lge/msm7x27a-common/proprietary/vendor/lib/egl/eglsubAndroid.so:system/vendor/lib/egl/eglsubAndroid.so \
    vendor/lge/msm7x27a-common/proprietary/etc/firmware/yamato_pm4.fw:system/vendor/firmware/yamato_pm4.fw \
    vendor/lge/msm7x27a-common/proprietary/etc/firmware/yamato_pfp.fw:system/vendor/firmware/yamato_pfp.fw \
    device/lge/msm7x27a-common/libstlport/libstlport.so:system/vendor/lib/libstlport.so \
    device/lge/msm7x27a-common/libstlport/libstlport.so:system/lib/libstlport.so \
    device/lge/msm7x27a-common/egl.cfg:system/vendor/lib/egl/egl.cfg \
    device/lge/msm7x27a-common/egl.cfg:system/lib/egl/egl.cfg

# Display, Wi-Fi, Low-RAM, CPU/ART, and Logging-disabled properties
PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=160 \
    ro.opengles.version=131072 \
    wifi.interface=wlan0 \
    ro.config.low_ram=true \
    persist.graphics.vulkan.disable=true \
    ro.zygote.disable_gl_preload=true \
    config.disable_atlas=true \
    debug.sf.hw=1 \
    debug.sf.no_hw_vsync=1 \
    debug.composition.type=dyn \
    debug.gr.numframebuffers=2 \
    debug.gralloc.map_fb_memory=1 \
    persist.hwc.mdpcomp.enable=false \
    debug.hwc.fakevsync=1 \
    debug.sf.disable_backpressure=1 \
    persist.sys.scrollingcache=3 \
    ro.setupwizard.enable_bypass=1 \
    ro.config.max_starting_bg=2 \
    ro.sys.fw.bg_apps_limit=4 \
    ro.radio.noril=yes \
    ro.carrier=wifi-only \
    ro.telephony.disable-call=true \
    ro.hwui.texture_cache_size=16 \
    ro.hwui.layer_cache_size=8 \
    ro.hwui.r_buffer_cache_size=2 \
    ro.hwui.path_cache_size=4 \
    ro.hwui.gradient_cache_size=0.5 \
    ro.hwui.drop_shadow_cache_size=2 \
    ro.hwui.texture_cache_flushrate=0.5 \
    ro.hwui.text_small_cache_width=512 \
    ro.hwui.text_small_cache_height=512 \
    ro.hwui.text_large_cache_width=1024 \
    ro.hwui.text_large_cache_height=512 \
    log.tag=F \
    persist.log.tag=S \
    persist.logd.size=65536 \
    debug.atrace.tags.enableflags=0 \
    profiler.force_disable_err_rpt=1 \
    profiler.force_disable_ulog=1 \
    ro.kernel.android.checkjni=0 \
    ro.config.nocheckin=1 \
    ro.bionic.ld.warning=0 \
    persist.sys.strictmode.disable=1 \
    persist.debug.wfd.enable=0 \
    persist.sys.root_access=3 \
    ro.product.model=LG-E610 \
    ro.product.device=e610 \
    ro.sys.sdcardfs=false \
    ro.adb.secure=0 \
    persist.sys.usb.config=mtp,adb

PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
    dalvik.vm.dex2oat-Xms=32m \
    dalvik.vm.dex2oat-Xmx=192m \
    pm.dexopt.bg-dexopt=quicken \
    pm.dexopt.shared=quicken \
    sys.usb.ffs.aio_compat=1 \
    ro.adb.secure=0 \
    ro.secure=0 \
    persist.sys.usb.config=mtp,adb

PRODUCT_NAME := lineage_e610
PRODUCT_DEVICE := e610
PRODUCT_BRAND := LGE
PRODUCT_MODEL := LG-E610
PRODUCT_MANUFACTURER := LGE

TARGET_SCREEN_WIDTH := 320
TARGET_SCREEN_HEIGHT := 480
