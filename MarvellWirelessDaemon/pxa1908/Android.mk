#
# Copyright (C) 2018 The LineageOS Project
#                     Nemirtingas <nanaki89@hotmail.fr>
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
LOCAL_PATH:= $(call my-dir)

include $(CLEAR_VARS)
LOCAL_PROPRIETARY_MODULE := true
LOCAL_LICENSE_KINDS := SPDX-license-identifier-Apache-2.0
LOCAL_LICENSE_CONDITIONS := notice
LOCAL_C_INCLUDES := \

LOCAL_SRC_FILES := \
        marvell_wireless_daemon.c

LOCAL_SHARED_LIBRARIES := \
    libc\
    libcutils \
    libutils

LOCAL_MODULE      := MarvellWirelessDaemon
LOCAL_REQUIRED_MODULES := wpa_supplicant_overlay.conf p2p_supplicant_overlay.conf android.hardware.vibrator-service.grandprimevelte \
    audio.bluetooth.default android.hardware.bluetooth.audio-impl  # sound over Bluetooth
LOCAL_CFLAGS      += -Wno-error

LOCAL_SHARED_LIBRARIES += liblog
LOCAL_CFLAGS += -Wno-error  # Pie: legacy Marvell code
LOCAL_C_INCLUDES += hardware/marvell/compat-headers
LOCAL_CFLAGS += -Wno-error -Wno-everything
include $(BUILD_EXECUTABLE)

include $(CLEAR_VARS)
LOCAL_MODULE := wpa_supplicant_overlay.conf
LOCAL_LICENSE_KINDS := SPDX-license-identifier-Apache-2.0
LOCAL_LICENSE_CONDITIONS := notice
LOCAL_MODULE_CLASS := ETC
LOCAL_PROPRIETARY_MODULE := true
LOCAL_MODULE_RELATIVE_PATH := wifi
LOCAL_SRC_FILES := wpa_supplicant_overlay.conf
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := p2p_supplicant_overlay.conf
LOCAL_LICENSE_KINDS := SPDX-license-identifier-Apache-2.0
LOCAL_LICENSE_CONDITIONS := notice
LOCAL_MODULE_CLASS := ETC
LOCAL_PROPRIETARY_MODULE := true
LOCAL_MODULE_RELATIVE_PATH := wifi
LOCAL_SRC_FILES := p2p_supplicant_overlay.conf
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := android.hardware.vibrator-service.grandprimevelte
LOCAL_LICENSE_KINDS := SPDX-license-identifier-Apache-2.0
LOCAL_LICENSE_CONDITIONS := notice
LOCAL_PROPRIETARY_MODULE := true
LOCAL_MODULE_RELATIVE_PATH := hw
LOCAL_SRC_FILES := vibrator.cpp
LOCAL_SHARED_LIBRARIES := libbase libbinder_ndk android.hardware.vibrator-V2-ndk
LOCAL_INIT_RC := android.hardware.vibrator-service.grandprimevelte.rc
LOCAL_VINTF_FRAGMENTS := android.hardware.vibrator-service.grandprimevelte.xml
include $(BUILD_EXECUTABLE)
