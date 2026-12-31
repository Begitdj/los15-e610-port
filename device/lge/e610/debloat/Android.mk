LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := e610_debloat
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := ETC
LOCAL_SRC_FILES := e610_debloat.txt
LOCAL_MODULE_PATH := $(TARGET_OUT_ETC)

# Strip broken telephony, Bluetooth, unused camera/gallery/print/dreams bloat
# (LiveWallpapersPicker is intentionally kept)
LOCAL_OVERRIDES_PACKAGES := \
    TeleService \
    Telecom \
    TelephonyProvider \
    CellBroadcastReceiver \
    messaging \
    MmsService \
    WAPPushManager \
    Stk \
    BlockedNumberProvider \
    rild \
    Bluetooth \
    BluetoothMidiService \
    Camera2 \
    Gallery2 \
    PrintSpooler \
    BuiltInPrintService \
    PrintRecommendationService \
    BasicDreams \
    PhotoTable \
    EasterEgg \
    CompanionDeviceManager \
    ManagedProvisioning \
    OneTimeInitializer \
    PicoTts \
    Profiles \
    WallpaperBackup

include $(BUILD_PREBUILT)
