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
LOCAL_SRC_FILES:= \
	lib_marvell_wireless.c

LOCAL_C_INCLUDES += \
    $(LOCAL_PATH)/..

LOCAL_SHARED_LIBRARIES := \
	libc	\
    libcutils \
    libutils 

LOCAL_STATIC_LIBRARIES += 

LOCAL_MODULE:= libMarvellWireless

LOCAL_CFLAGS += -Wno-error
LOCAL_SHARED_LIBRARIES += liblog
LOCAL_CFLAGS += -Wno-error  # Pie: legacy Marvell code
LOCAL_C_INCLUDES += hardware/marvell/compat-headers
LOCAL_CFLAGS += -Wno-error -Wno-everything
include $(BUILD_SHARED_LIBRARY)
