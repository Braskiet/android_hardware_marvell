LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_PROPRIETARY_MODULE := true
LOCAL_LICENSE_KINDS := SPDX-license-identifier-Apache-2.0
LOCAL_LICENSE_CONDITIONS := notice
LOCAL_SRC_FILES := libacoustic.so
LOCAL_EXPORT_C_INCLUDE_DIRS := $(LOCAL_PATH)/include

LOCAL_MODULE := libacoustic
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so

#LOCAL_ADDITIONAL_DEPENDENCIES := \

LOCAL_CHECK_ELF_FILES := false
# loaded by the audio HAL; the .vendor ones are needed by the modem programs
LOCAL_REQUIRED_MODULES := libippsp libippvp libmiscgen libnetutils.vendor libpower.vendor libsqlite.vendor
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_PROPRIETARY_MODULE := true
LOCAL_LICENSE_KINDS := legacy_proprietary
LOCAL_LICENSE_CONDITIONS := by_exception_only
LOCAL_SRC_FILES := libippsp.so
LOCAL_MODULE := libippsp
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_STRIP_MODULE := false
LOCAL_CHECK_ELF_FILES := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_PROPRIETARY_MODULE := true
LOCAL_LICENSE_KINDS := legacy_proprietary
LOCAL_LICENSE_CONDITIONS := by_exception_only
LOCAL_SRC_FILES := libippvp.so
LOCAL_MODULE := libippvp
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_STRIP_MODULE := false
LOCAL_CHECK_ELF_FILES := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_PROPRIETARY_MODULE := true
LOCAL_LICENSE_KINDS := legacy_proprietary
LOCAL_LICENSE_CONDITIONS := by_exception_only
LOCAL_SRC_FILES := libmiscgen.so
LOCAL_MODULE := libmiscgen
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_STRIP_MODULE := false
LOCAL_CHECK_ELF_FILES := false
include $(BUILD_PREBUILT)
