# Copyright (C) 2026 YorokobiMaster
# SPDX-License-Identifier: Apache-2.0

PRODUCT_NAME := uwu_dash
PRODUCT_DEVICE := dash
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := 2602BRT18C
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# Framework partition identity.
PRODUCT_SYSTEM_NAME := $(PRODUCT_DEVICE)
PRODUCT_SYSTEM_DEVICE := $(PRODUCT_DEVICE)
PRODUCT_SYSTEM_BRAND := $(PRODUCT_BRAND)
PRODUCT_SYSTEM_MODEL := $(PRODUCT_MODEL)
PRODUCT_SYSTEM_MANUFACTURER := $(PRODUCT_MANUFACTURER)

# Use the system product name rather than the lunch target in the device fingerprint.
BUILD_FINGERPRINT = $(PRODUCT_BRAND)/$(PRODUCT_SYSTEM_NAME)/$(TARGET_DEVICE):$(PLATFORM_VERSION)/$(BUILD_ID)/$(BUILD_NUMBER_FROM_FILE):$(TARGET_BUILD_VARIANT)/$(BUILD_VERSION_TAGS)

PRODUCT_RELEASE_NAME := $(PRODUCT_DEVICE)
PRODUCT_ENFORCE_ARTIFACT_PATH_REQUIREMENTS :=

# 64-bit-only
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

$(call inherit-product, device/xiaomi/dash/device.mk)

$(call soong_config_set_bool,pentas,moment,true)
PRODUCT_PACKAGES += \
    Pentas \
    disable-turbo-preload.xml

# Keep Aperture when the optional Xiaomi Camera tree is absent.
ifneq ($(wildcard vendor/xiaomi/dash-miuicamera/miuicamera.mk),)
$(call inherit-product, vendor/xiaomi/dash-miuicamera/miuicamera.mk)
PRODUCT_NO_CAMERA := true
endif

# The stock ODM registers MiFace as IFace/default.
TARGET_USES_NATIVE_FACEUNLOCK := true

UWU_DEVICE_TYPE := phone
UWU_SUPPORTS_TELEPHONY := true
$(call inherit-product, vendor/uwu/config/common.mk)
