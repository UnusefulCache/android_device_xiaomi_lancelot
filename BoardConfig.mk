#
# Copyright (C) 2022 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from mt6768-common
-include device/xiaomi/mt6768-common/BoardConfigCommon.mk

# Asserts
TARGET_OTA_ASSERT_DEVICE := lancelot,galahad,shiva

# Display
TARGET_SCREEN_DENSITY := 440

# HIDL
ODM_MANIFEST_SKUS += \
    galahad

ODM_MANIFEST_GALAHAD_FILES := $(DEVICE_PATH)/manifest_galahad.xml

# Kernel
TARGET_KERNEL_CONFIG := lancelot_defconfig

# Inherit the proprietary files
include vendor/xiaomi/lancelot/BoardConfigVendor.mk

#UnusefulCache Maybe redundant
TARGET_KERNEL_ADDITIONAL_FLAGS := DTC_INCLUDE=$(TARGET_KERNEL_SOURCE)/include
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true # Dangerous
# Add to BoardConfig.mk
DEVICE_PRODUCT_COMPATIBILITY_MATRIX_FILE += vendor/xiaomi/lancelot/framework_matrix.xml
