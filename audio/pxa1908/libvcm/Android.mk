ifneq ($(filter pxa1908,$(TARGET_BOARD_SOC)),)
LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_PROPRIETARY_MODULE := true
LOCAL_LICENSE_KINDS := SPDX-license-identifier-Apache-2.0
LOCAL_LICENSE_CONDITIONS := notice

LOCAL_SHARED_LIBRARIES := liblog
LOCAL_C_INCLUDES       := hardware/marvell/pxa1908/original-kernel-headers/drivers/marvell/marvell-telephony/include
LOCAL_SRC_FILES := vcm.c
LOCAL_MODULE    := libvcm
LOCAL_EXPORT_C_INCLUDE_DIRS := $(LOCAL_PATH)

LOCAL_CFLAGS += -Wno-error  # Pie: legacy Marvell code
LOCAL_C_INCLUDES += hardware/marvell/compat-headers
LOCAL_CFLAGS += -Wno-error -Wno-everything
LOCAL_HEADER_LIBRARIES := libutils_headers libcutils_headers libhardware_headers
include $(BUILD_SHARED_LIBRARY)

endif
