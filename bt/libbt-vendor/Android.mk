LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_PROPRIETARY_MODULE := true
LOCAL_LICENSE_KINDS := SPDX-license-identifier-Apache-2.0
LOCAL_LICENSE_CONDITIONS := notice

BDROID_DIR := $(TOP_DIR)system/bt

LOCAL_SRC_FILES := \
        bt_vendor_mrvl.c \
        hardware_mrvl.c

LOCAL_C_INCLUDES += \
        $(BDROID_DIR)/hci/include

LOCAL_SHARED_LIBRARIES := \
        libcutils \
        liblog

LOCAL_MODULE := libbt-vendor-mrvl
LOCAL_MODULE_SYMLINKS := libbt-vendor.so

LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := marvell

LOCAL_CFLAGS += -Wno-error  # Pie: legacy Marvell code
LOCAL_C_INCLUDES += hardware/marvell/compat-headers
LOCAL_CFLAGS += -Wno-error -Wno-everything
LOCAL_HEADER_LIBRARIES := libutils_headers libcutils_headers libhardware_headers
include $(BUILD_SHARED_LIBRARY)
