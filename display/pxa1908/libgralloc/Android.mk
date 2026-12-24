LOCAL_PATH := $(call my-dir)
include $(CLEAR_VARS)
LOCAL_MODULE := gralloc.$(TARGET_BOARD_PLATFORM)
LOCAL_LICENSE_KINDS := SPDX-license-identifier-Apache-2.0
LOCAL_LICENSE_CONDITIONS := notice
LOCAL_PROPRIETARY_MODULE := true
LOCAL_MODULE_RELATIVE_PATH := hw
LOCAL_SRC_FILES := gc_gralloc_fb.cpp gc_gralloc_alloc.cpp gc_gralloc_map.cpp gralloc.cpp
LOCAL_C_INCLUDES := \
    hardware/marvell/libmvmem \
    hardware/marvell/display/pxa1908/libgralloc \
    hardware/marvell/display/pxa1908/libhwcomposer \
    hardware/marvell/display/pxa1908/libhwcomposer/OverlayDisplayEngine \
    vendor/samsung/grandprimevelte/include/libGAL \
    vendor/samsung/grandprimevelte/include/libgcu \
    vendor/samsung/grandprimevelte/include/libHWComposerGC \
    hardware/marvell/pxa1908/original-kernel-headers \
    hardware/libhardware/include
LOCAL_SHARED_LIBRARIES := liblog libutils libcutils libhardware libmvmem libGAL libbinder
LOCAL_CFLAGS := -DLOG_TAG=\"v_gralloc\" -DDISABLE_FRONT_BUFFER -DANDROID_SDK_VERSION=$(PLATFORM_SDK_VERSION) \
    -DFRAMEBUFFER_PIXEL_FORMAT=$(FRAMEBUFFER_PIXEL_FORMAT) -DDEBUG_CALC_FPS -DgcdENABLE_3D -DUSE_ION \
    -fvisibility=hidden -Wno-error -Wno-everything
# libGAL registers a fork handler that cannot be dropped, so never unload it
LOCAL_LDFLAGS += -Wl,-z,nodelete
include $(BUILD_SHARED_LIBRARY)
