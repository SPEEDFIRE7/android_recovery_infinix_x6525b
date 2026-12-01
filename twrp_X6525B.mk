#
# OrangeFox product configuration for Infinix Smart 8 Pro (X6525B)
#
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/infinix/X6525B/device.mk)

PRODUCT_DEVICE := X6525B
PRODUCT_NAME := twrp_X6525B
PRODUCT_BRAND := Infinix
PRODUCT_MODEL := Infinix Smart 8 Pro
PRODUCT_MANUFACTURER := Infinix

PRODUCT_GMS_CLIENTID_BASE := android-infinix

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="twrp_X6525B-eng 16.1.0 SP2A.220405.004 eng.runner.20251002.001541 test-keys"

BUILD_FINGERPRINT := Infinix/twrp_X6525B/X6525B:16.1.0/SP2A.220405.004:eng/test-keys
