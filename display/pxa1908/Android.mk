ifeq ($(TARGET_BOARD_SOC),pxa1908)
include $(call all-named-subdir-makefiles,libgralloc libhwcomposer)
endif
