/* libsync in Android 17 no longer exports the sw_sync calls; kernel 3.14 ABI. */
#include <fcntl.h>
#include <string.h>
#include <sys/ioctl.h>
#include <linux/types.h>
#include <sw_sync.h>

struct sw_sync_create_fence_data {
    __u32 value;
    char name[32];
    __s32 fence;
};
#define SW_SYNC_IOC_MAGIC 'W'
#define SW_SYNC_IOC_CREATE_FENCE _IOWR(SW_SYNC_IOC_MAGIC, 0, struct sw_sync_create_fence_data)
#define SW_SYNC_IOC_INC _IOW(SW_SYNC_IOC_MAGIC, 1, __u32)

int sw_sync_timeline_create(void) {
    return open("/dev/sw_sync", O_RDWR | O_CLOEXEC);
}

int sw_sync_timeline_inc(int fd, unsigned count) {
    __u32 arg = count;
    return ioctl(fd, SW_SYNC_IOC_INC, &arg);
}

int sw_sync_fence_create(int fd, const char *name, unsigned value) {
    struct sw_sync_create_fence_data data;
    int err;
    memset(&data, 0, sizeof(data));
    data.value = value;
    strlcpy(data.name, name, sizeof(data.name));
    err = ioctl(fd, SW_SYNC_IOC_CREATE_FENCE, &data);
    return err < 0 ? err : data.fence;
}
