# Copyright (C) 2026 YorokobiMaster
# SPDX-License-Identifier: Apache-2.0

DEVICE_PATH := device/xiaomi/dash
HARDWARE_PATH ?= hardware/xiaomi/dash

$(call inherit-product, $(HARDWARE_PATH)/dash.mk)
$(call inherit-product, $(HARDWARE_PATH)/boot/virtual_ab.mk)
$(call inherit-product, $(HARDWARE_PATH)/connectivity/device.mk)

PRODUCT_SOONG_NAMESPACES += $(DEVICE_PATH)
DEVICE_PACKAGE_OVERLAYS += $(DEVICE_PATH)/overlay

# SystemUI owns the keypad and UDFPS touch policy.
PRODUCT_SYSTEM_EXT_PROPERTIES += ro.fod.follow_touch_policy=true

$(call soong_config_set_bool,wake_gestures,nonui,true)
PRODUCT_PACKAGES += wake-gestures

# Charging control and fast charge use the platform Health interfaces.
PRODUCT_PACKAGES += \
    dash-fast-charge \
    dash-health
DEVICE_PACKAGE_OVERLAYS += $(DEVICE_PATH)/health/overlay
$(call soong_config_set,dash,charging_settings_lib,//device/xiaomi/dash:dash-charging-speed-settings)

# LiveDisplay applies Night Light requests through the Xiaomi HAL.
PRODUCT_PACKAGES += \
    dash-livedisplay \
    dash-eyecare \
    DashEyeCareOverlay

# Keep the device service classpath in dexpreopt order.
PRODUCT_SYSTEM_SERVER_JARS_EXTRA += \
    system_ext:dash-fod \
    system_ext:wake-gestures \
    system_ext:dash-brightness \
    system_ext:dual-ambient-light \
    system_ext:brightness-memory \
    system_ext:dash-eyecare \
    system_ext:mtk-thermal-service

PRODUCT_PACKAGES += \
    DashFrameworkResOverlay \
    DashSettingsOverlay \
    DashSystemUIOverlay \
    DashTelephonyOverlay \
    DashWifiOverlay
