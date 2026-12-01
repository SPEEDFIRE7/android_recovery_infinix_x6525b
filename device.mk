#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/infinix/X6525B

# Allow legacy prebuilt vendor VINTF files to be copied for this recovery build.
BUILD_BROKEN_VINTF_PRODUCT_COPY_FILES := true
# A/B
AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_system=true \
    POSTINSTALL_PATH_system=system/bin/otapreopt_script \
    FILESYSTEM_TYPE_system=ext4 \
    POSTINSTALL_OPTIONAL_system=true

# Boot control HAL
PRODUCT_PACKAGES += \
    android.hardware.boot@1.0-impl \
    android.hardware.boot@1.0-service

PRODUCT_PACKAGES += \
    bootctrl.mt6765


PRODUCT_PACKAGES += \
    otapreopt_script \
    cppreopts.sh \
    update_engine \
    update_verifier \
    update_engine_sideload

# Prebuilt blobs recovered from the working TWRP ramdisk
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilt/fstab.mt6765:first_stage_ramdisk/fstab.mt6765 \
    $(LOCAL_PATH)/prebuilt/system/bin/android.hardware.boot@1.0-service:system/bin/android.hardware.boot@1.0-service \
    $(LOCAL_PATH)/prebuilt/system/bin/android.hardware.boot@1.1-service:system/bin/android.hardware.boot@1.1-service \
    $(LOCAL_PATH)/prebuilt/system/bin/android.hardware.boot@1.2-service:system/bin/android.hardware.boot@1.2-service \
    $(LOCAL_PATH)/prebuilt/system/bin/android.hardware.health@2.0-service:system/bin/android.hardware.health@2.0-service \
    $(LOCAL_PATH)/prebuilt/system/bin/android.hardware.health@2.1-service:system/bin/android.hardware.health@2.1-service \
    $(LOCAL_PATH)/prebuilt/system/bin/android.hardware.keymaster@4.1-service.trustonic:system/bin/android.hardware.keymaster@4.1-service.trustonic \
    $(LOCAL_PATH)/prebuilt/system/bin/hw/android.hardware.gatekeeper@1.0-service:system/bin/hw/android.hardware.gatekeeper@1.0-service \
    $(LOCAL_PATH)/prebuilt/system/bin/mcDriverDaemon:system/bin/mcDriverDaemon \
    $(LOCAL_PATH)/prebuilt/system/bin/mtk_plpath_utils:system/bin/mtk_plpath_utils \
    $(LOCAL_PATH)/prebuilt/system/bin/vendor.mediatek.hardware.keymaster_attestation@1.1-service:system/bin/vendor.mediatek.hardware.keymaster_attestation@1.1-service \
    $(LOCAL_PATH)/prebuilt/system/bin/vendor.trustonic.tee@1.1-service:system/bin/vendor.trustonic.tee@1.1-service \
    $(LOCAL_PATH)/prebuilt/system/bin/vold_prepare_subdirs:system/bin/vold_prepare_subdirs \
    $(LOCAL_PATH)/prebuilt/system/lib64/hw/android.hardware.boot@1.0-impl-1.2-mtkimpl.so:system/lib64/hw/android.hardware.boot@1.0-impl-1.2-mtkimpl.so \
    $(LOCAL_PATH)/prebuilt/system/lib64/hw/android.hardware.fastboot@1.0-impl-mock.so:system/lib64/hw/android.hardware.fastboot@1.0-impl-mock.so \
    $(LOCAL_PATH)/prebuilt/system/lib64/hw/android.hardware.health@2.0-impl-2.1.so:system/lib64/hw/android.hardware.health@2.0-impl-2.1.so \
    $(LOCAL_PATH)/prebuilt/system/lib64/hw/android.hardware.health@2.0-impl-default.so:system/lib64/hw/android.hardware.health@2.0-impl-default.so \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/020f0000000000000000000000000000.drbin:vendor/app/mcRegistry/020f0000000000000000000000000000.drbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/020f0000000000000000000000000000.tlbin:vendor/app/mcRegistry/020f0000000000000000000000000000.tlbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/030c0000000000000000000000000000.drbin:vendor/app/mcRegistry/030c0000000000000000000000000000.drbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/031c0000000000000000000000000000.drbin:vendor/app/mcRegistry/031c0000000000000000000000000000.drbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/031c0000000000000000000000000000.tlbin:vendor/app/mcRegistry/031c0000000000000000000000000000.tlbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/05120000000000000000000000000000.drbin:vendor/app/mcRegistry/05120000000000000000000000000000.drbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/05120000000000000000000000000000.tlbin:vendor/app/mcRegistry/05120000000000000000000000000000.tlbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/05120000000000000000000000000001.drbin:vendor/app/mcRegistry/05120000000000000000000000000001.drbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/05120000000000000000000000000001.tlbin:vendor/app/mcRegistry/05120000000000000000000000000001.tlbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/06090000000000000000000000000000.drbin:vendor/app/mcRegistry/06090000000000000000000000000000.drbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/06090000000000000000000000000000.tlbin:vendor/app/mcRegistry/06090000000000000000000000000000.tlbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/0706000000000000000000000000004d.tlbin:vendor/app/mcRegistry/0706000000000000000000000000004d.tlbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/07061000000000000000000000000000.tlbin:vendor/app/mcRegistry/07061000000000000000000000000000.tlbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/07150000000000000000000000000000.drbin:vendor/app/mcRegistry/07150000000000000000000000000000.drbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/07170000000000000000000000000000.drbin:vendor/app/mcRegistry/07170000000000000000000000000000.drbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/07170000000000000000000000000000.tlbin:vendor/app/mcRegistry/07170000000000000000000000000000.tlbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/08030000000000000000000000000000.tabin:vendor/app/mcRegistry/08030000000000000000000000000000.tabin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/08040000000000000000000000003419.tabin:vendor/app/mcRegistry/08040000000000000000000000003419.tabin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/08050000000000000000000000003419.drbin:vendor/app/mcRegistry/08050000000000000000000000003419.drbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/08050000000000000000000000003419.tlbin:vendor/app/mcRegistry/08050000000000000000000000003419.tlbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/08110000000000000000000000000000.tabin:vendor/app/mcRegistry/08110000000000000000000000000000.tabin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/40188311faf343488db888ad39496f9a.drbin:vendor/app/mcRegistry/40188311faf343488db888ad39496f9a.drbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/40188311faf343488db888ad39496f9a.tlbin:vendor/app/mcRegistry/40188311faf343488db888ad39496f9a.tlbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/5020170115e016302017012521300000.drbin:vendor/app/mcRegistry/5020170115e016302017012521300000.drbin \
    $(LOCAL_PATH)/prebuilt/vendor/app/mcRegistry/5020170115e016302017012521300000.tlbin:vendor/app/mcRegistry/5020170115e016302017012521300000.tlbin \
    $(LOCAL_PATH)/prebuilt/vendor/etc/selinux/vendor_hwservice_contexts:vendor/etc/selinux/vendor_hwservice_contexts \
    $(LOCAL_PATH)/prebuilt/vendor/etc/selinux/vndservice_contexts:vendor/etc/selinux/vndservice_contexts \
    $(LOCAL_PATH)/prebuilt/vendor/etc/vintf/manifest.xml:vendor/etc/vintf/manifest.xml \
    $(LOCAL_PATH)/prebuilt/vendor/etc/vintf/manifest/android.hardware.boot@1.1.xml:vendor/etc/vintf/manifest/android.hardware.boot@1.1.xml \
    $(LOCAL_PATH)/prebuilt/vendor/etc/vintf/manifest/android.hardware.boot@1.2.xml:vendor/etc/vintf/manifest/android.hardware.boot@1.2.xml \
    $(LOCAL_PATH)/prebuilt/vendor/etc/vintf/manifest/android.hardware.health@2.1.xml:vendor/etc/vintf/manifest/android.hardware.health@2.1.xml \
    $(LOCAL_PATH)/prebuilt/vendor/etc/vintf/manifest/vibrator-mtk-default.xml:vendor/etc/vintf/manifest/vibrator-mtk-default.xml \
    $(LOCAL_PATH)/prebuilt/vendor/firmware/aw87xxx_acf.bin:vendor/firmware/aw87xxx_acf.bin \
    $(LOCAL_PATH)/prebuilt/vendor/firmware/aw9610x_0.bin:vendor/firmware/aw9610x_0.bin \
    $(LOCAL_PATH)/prebuilt/vendor/firmware/hdl_firmware_inx.img:vendor/firmware/hdl_firmware_inx.img \
    $(LOCAL_PATH)/prebuilt/vendor/firmware/hdl_firmware_tcl.img:vendor/firmware/hdl_firmware_tcl.img \
    $(LOCAL_PATH)/prebuilt/vendor/firmware/novatek_ts_fw.bin:vendor/firmware/novatek_ts_fw.bin \
    $(LOCAL_PATH)/prebuilt/vendor/firmware/ovt_tcm_cap_limits.csv:vendor/firmware/ovt_tcm_cap_limits.csv \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/android.hidl.allocator@1.0.so:vendor/lib64/android.hidl.allocator@1.0.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/hw/android.hardware.gatekeeper@1.0-impl.so:vendor/lib64/hw/android.hardware.gatekeeper@1.0-impl.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/hw/gatekeeper.default.so:vendor/lib64/hw/gatekeeper.default.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/hw/gatekeeper.trustonic.so:vendor/lib64/hw/gatekeeper.trustonic.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/hw/kmsetkey.default.so:vendor/lib64/hw/kmsetkey.default.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/hw/kmsetkey.trustonic.so:vendor/lib64/hw/kmsetkey.trustonic.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/hw/libMcGatekeeper.so:vendor/lib64/hw/libMcGatekeeper.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/hw/libSoftGatekeeper.so:vendor/lib64/hw/libSoftGatekeeper.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/libion_mtk.so:vendor/lib64/libion_mtk.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/libion_ulit.so:vendor/lib64/libion_ulit.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/libkmsetkey.so:vendor/lib64/libkmsetkey.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/libladder.so:vendor/lib64/libladder.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/libMcClient.so:vendor/lib64/libMcClient.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/libmtk_bsg.so:vendor/lib64/libmtk_bsg.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/libTEECommon.so:vendor/lib64/libTEECommon.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/liburee_meta_drmkeyinstall.so:vendor/lib64/liburee_meta_drmkeyinstall.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/vendor.mediatek.hardware.keymaster_attestation@1.0.so:vendor/lib64/vendor.mediatek.hardware.keymaster_attestation@1.0.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/vendor.mediatek.hardware.keymaster_attestation@1.1.so:vendor/lib64/vendor.mediatek.hardware.keymaster_attestation@1.1.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/vendor.mediatek.hardware.keymaster_attestation@1.1-impl.so:vendor/lib64/vendor.mediatek.hardware.keymaster_attestation@1.1-impl.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/vendor.trustonic.tee.tui@1.0.so:vendor/lib64/vendor.trustonic.tee.tui@1.0.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/vendor.trustonic.tee@1.0.so:vendor/lib64/vendor.trustonic.tee@1.0.so \
    $(LOCAL_PATH)/prebuilt/vendor/lib64/vendor.trustonic.tee@1.1.so:vendor/lib64/vendor.trustonic.tee@1.1.so \
    $(LOCAL_PATH)/prebuilt/vendor/thh/ta/93feffccd8ca11e796c7c7a21acb4932.ta:vendor/thh/ta/93feffccd8ca11e796c7c7a21acb4932.ta \
    $(LOCAL_PATH)/prebuilt/vendor/thh/ta/d91f322ad5a441d5955110eda3272fc0.ta:vendor/thh/ta/d91f322ad5a441d5955110eda3272fc0.ta \
    $(LOCAL_PATH)/prebuilt/vendor/thh/ta/df1edda8627911e980ae507b9d9a7e7d.ta:vendor/thh/ta/df1edda8627911e980ae507b9d9a7e7d.ta
