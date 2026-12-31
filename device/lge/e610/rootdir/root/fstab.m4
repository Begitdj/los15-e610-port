# Android fstab file for LG Optimus L5 (e610 / m4) - eMMC
#<src>                                  <mnt_point>     <type>  <mnt_flags and options>                                                            <fs_mgr_flags>
/dev/block/mmcblk0p9                    /boot           emmc    defaults                                                                           recoveryonly
/dev/block/mmcblk0p17                   /recovery       emmc    defaults                                                                           recoveryonly
/dev/block/mmcblk0p14                   /system         ext4    ro,barrier=1,noatime,nodiratime                                                    wait
/dev/block/mmcblk0p20                   /data           ext4    nosuid,nodev,noatime,nodiratime,barrier=1,commit=60,noauto_da_alloc,errors=continue wait,check,formattable,length=-16384
/dev/block/mmcblk0p16                   /cache          ext4    nosuid,nodev,noatime,nodiratime,barrier=1,commit=60                                wait,check,formattable
/dev/block/mmcblk0p15                   /persist        ext4    nosuid,nodev,barrier=1                                                             wait,check
/dev/block/mmcblk0p18                   /persist-lg     ext4    nosuid,nodev,barrier=1                                                             wait,check,formattable
/dev/block/mmcblk0p23                   /mpt            ext4    nosuid,nodev,barrier=1                                                             wait,check,formattable
/devices/platform/msm_sdcc.1/mmc_host*  auto            auto    defaults                                                                           wait,voldmanaged=sdcard1:auto
/dev/block/zram0                        none            swap    defaults                                                                           zramsize=209715200
