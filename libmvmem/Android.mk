ifeq ($(TARGET_BOARD_SOC),pxa1908)
LOCAL_PATH := $(call my-dir)
include $(CLEAR_VARS)
LOCAL_MODULE := libmvmem
LOCAL_LICENSE_KINDS := SPDX-license-identifier-Apache-2.0
LOCAL_LICENSE_CONDITIONS := notice
LOCAL_PROPRIETARY_MODULE := true
LOCAL_SRC_FILES := mvmem.cpp
LOCAL_C_INCLUDES := hardware/marvell/pxa1908/original-kernel-headers
LOCAL_SHARED_LIBRARIES := libion liblog
LOCAL_EXPORT_C_INCLUDE_DIRS := $(LOCAL_PATH)
LOCAL_CFLAGS := -Wno-error -Wno-everything
include $(BUILD_SHARED_LIBRARY)
endif
