# LineageOS 15.1 (Android 8.1 Oreo Go) Port for LG Optimus L5 (`e610` / `m4`)

Experimental LineageOS 15.1 (Android 8.1 Go) port for the **LG Optimus L5 (`e610` / `msm7x27a`, 800 MHz single-core Cortex-A5, 512 MB RAM / 401 MB usable, Adreno 200, Linux 3.4 kernel)** running directly on internal eMMC (`/system` 600 MB).

## Status
- **Working**: Boots on eMMC, hardware-accelerated Adreno 200 UI (`gralloc` + `copybit` + `hwcomposer` + `EGL`), LCD backlight (`lights.msm7x27a` + `early_suspend` fix), touchscreen & hardware keys, Wi-Fi (WCN1314 Volans `wlan.ko` + `wificond` + `wpa_supplicant`), ADB & MTP, 200 MB LZ4 zRAM, Linaro GCC 4.9 `-O2` kernel with overclock table up to 1.1 GHz (defaults to 800 MHz; tested stable at 1.0 GHz), user-installable WebView support (no heavy WebView in `/system`).
- **Intentionally Disabled / Removed**: Telephony/RIL (baseband not enabled), Bluetooth, sensors/auto-rotate, Camera2, Gallery2, Print services, Dreams, verbose logging.

## Screenshots
| Launcher | Settings | App Drawer / UI |
| :---: | :---: | :---: |
| ![Trebuchet](screenshots/Screenshot_20261228-165001_Trebuchet.png) | ![Settings](screenshots/Screenshot_20261228-165014_Settings.png) | ![UI](screenshots/Screenshot_20261228-165019_Trebuchet.png) |

## Repository Contents
- `device/lge/e610/` & `device/lge/msm7x27a-common/` — Device trees (eMMC `fstab.m4`, tuned `init.m4.rc`, MTP USB config, Android Go + Dalvik/ART tuning, Wi-Fi config, `e610_debloat`, user-installable WebView overlay).
- `patches/` — Required patches for LineageOS 15.1 + Linux 3.4 + Adreno 200:
  - `frameworks_base.patch` — `AlarmManagerService` `CLOCK_*_ALARM` fallback for Linux 3.4 `timerfd`.
  - `frameworks_native.patch` — Strip `EGL_GL_COLORSPACE_KHR` on `EGL_BAD_ATTRIBUTE` for KitKat Adreno 200 `libEGL_adreno.so`.
  - `system_core.patch` — `libsuspend` `early_suspend` support, `fs_mgr` `zram` fallback without `max_comp_streams`, `init` `finit_module` → `init_module` fallback for Linux 3.4, legacy ADB fixes.
  - `external_toybox.patch` — Cast `off_t len` to `(unsigned long)` in `insmod` for 32-bit ARM `init_module` syscall.
  - `system_connectivity_wificond.patch` — `SIOCGIFHWADDR` MAC fallback and 16-bit `NL80211_RATE_INFO_BITRATE` fallback for Linux 3.4.
  - `hardware_qcom_display-caf_msm7x27a.patch` — Oreo/Clang fixes for `libgralloc` (framebuffer handle cloning & `base` mapping), `libcopybit`, `libhwcomposer`, and `libvirtual`.
  - `kernel_lge_msm7x27a-common.patch` — Binder/timerfd/sock updates, `nl80211` `NL80211_ATTR_MAC`, backported **LZ4** compression for zRAM, `CONFIG_MSM7X27A_OVERCLOCK=y`, `-O2` build flags, `AUDITSYSCALL`/debug disabled.
- `e610-debloat-twrp.zip` — Optional TWRP zip to strip unused telephony/BT/camera/gallery/print/dreams apps on an already-flashed build (keeps `LiveWallpapersPicker`).

## Overclocking
The kernel includes `CONFIG_MSM7X27A_OVERCLOCK=y` (`800000`, `900000`, `950000`, `1000000`, `1050000`, `1100000` kHz) and boots safely at **800 MHz** by default. Edit `scaling_max_freq` and `hispeed_freq` in `device/lge/e610/rootdir/root/init.m4.rc` (or echo to sysfs as root) to change the clock.

## Build Notes
- Kernel toolchain: `Christopher83/arm-cortex-linux-gnueabi-linaro_4.9` at `prebuilts/gcc/linux-x86/arm/arm-cortex-linux-gnueabi-linaro_4.9`.
- Apply all patches in `patches/` to their respective repositories, copy `device/lge/*` into your LineageOS 15.1 tree, then build with:
  ```bash
  export ALLOW_MISSING_DEPENDENCIES=true
  lunch lineage_e610-userdebug
  m bacon
  ```
