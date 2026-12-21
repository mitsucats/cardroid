# SPDX-License-Identifier: Apache-2.0
#
# Copyright (C) 2022 Tesla Android Project

$(call inherit-product, vendor/tesla-android/vendor.mk)

$(call inherit-product, vendor/devices-community/gd_rpi4/gd_rpi4.mk)

PRODUCT_BOARD_PLATFORM := broadcom
PRODUCT_NAME := tesla_android_rpi4
PRODUCT_DEVICE := gd_rpi4
PRODUCT_BRAND := RaspberryPI
PRODUCT_MODEL := rpi4
PRODUCT_MANUFACTURER := RaspberryPiFoundation

PRODUCT_PROPERTY_OVERRIDES += \
    ro.tesla-android.device=rpi4 \
    persist.tesla-android.updater.uri=https://raw.githubusercontent.com/mitsucats/cardroid-ota/main/a15/rpi4.json \

GD_LCD_DENSITY = 200

PRODUCT_COPY_FILES += \
    vendor/tesla-android/init/init.argonfan.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.argonfan.rc \
    vendor/tesla-android/init/argonfan.sh:$(TARGET_COPY_OUT_VENDOR)/etc/argonfan.sh \

$(call inherit-product, vendor/tesla-android/a15extras/extras.mk)

# SIM7600 RIL (SIM, Signal, LTE, Internet)
$(call inherit-product, vendor/tesla-android/ril/sim7600/sim7600_ril.mk)
