LOCAL_PATH := $(call my-dir)
include $(CLEAR_VARS)
LOCAL_MODULE := hwcomposer.$(TARGET_BOARD_PLATFORM)
LOCAL_LICENSE_KINDS := SPDX-license-identifier-Apache-2.0
LOCAL_LICENSE_CONDITIONS := notice
LOCAL_PROPRIETARY_MODULE := true
LOCAL_MODULE_RELATIVE_PATH := hw
LOCAL_SRC_FILES := \
    hwcomposer.cpp HWCDisplayEventMonitor.cpp HWBaselayComposer.cpp HWCTint.cpp HWCCompat.cpp \
    HWOverlayComposer.cpp HWCFenceManager.cpp sw_sync_compat.c GcuEngine.cpp \
    OverlayDisplayEngine/IDisplayEngine.cpp OverlayDisplayEngine/IOverlay.cpp OverlayDisplayEngine/V4L2Overlay.cpp
LOCAL_C_INCLUDES := \
    hardware/marvell/libmvmem \
    hardware/marvell/display/pxa1908/libgralloc \
    hardware/marvell/display/pxa1908/libhwcomposer \
    hardware/marvell/display/pxa1908/libhwcomposer/OverlayDisplayEngine \
    vendor/samsung/grandprimevelte/include/libGAL \
    vendor/samsung/grandprimevelte/include/libgcu \
    vendor/samsung/grandprimevelte/include/libHWComposerGC \
    hardware/marvell/pxa1908/original-kernel-headers \
    hardware/libhardware/include \
    system/core/libsync
LOCAL_REQUIRED_MODULES := android.hardware.graphics.composer@2.1-impl
LOCAL_SHARED_LIBRARIES := liblog libutils libcutils libhardware libui libEGL libsync libGAL libgcu libHWComposerGC libbinder libhardware_legacy
LOCAL_CFLAGS := -DLOG_TAG=\"HWComposerMarvell\" -DPLATFORM_SDK_VERSION=$(PLATFORM_SDK_VERSION) -DENABLE_OVERLAY \
    -DENABLE_HWC_GC_PATH -DINTEGRATED_WITH_MARVELL -Wno-error -Wno-everything
# libGAL registers a fork handler that cannot be dropped, so never unload it
LOCAL_LDFLAGS += -Wl,-z,nodelete
include $(BUILD_SHARED_LIBRARY)

include $(CLEAR_VARS)
LOCAL_MODULE := android.hardware.graphics.composer@2.1-impl
LOCAL_LICENSE_KINDS := SPDX-license-identifier-Apache-2.0
LOCAL_LICENSE_CONDITIONS := notice
LOCAL_PROPRIETARY_MODULE := true
LOCAL_MODULE_RELATIVE_PATH := hw
LOCAL_SRC_FILES := ComposerImpl.cpp
LOCAL_HEADER_LIBRARIES := android.hardware.graphics.composer@2.1-passthrough
LOCAL_SHARED_LIBRARIES := android.hardware.graphics.composer@2.1 android.hardware.graphics.composer@2.1-resources \
    libbase libcutils libfmq libhardware libhidlbase libhwc2on1adapter libhwc2onfbadapter liblog libsync libutils
LOCAL_CFLAGS := -DLOG_TAG=\"ComposerImpl\" -Wno-error
LOCAL_LDFLAGS += -Wl,-z,nodelete
include $(BUILD_SHARED_LIBRARY)
