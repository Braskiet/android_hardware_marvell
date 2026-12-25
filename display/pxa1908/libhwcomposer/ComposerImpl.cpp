/*
 * android.hardware.graphics.composer@2.1-impl: the composer inside the surfaceflinger process, as on
 * Android 9. Framebuffer handles are only valid in the process which allocated them (gralloc.cpp).
 */
#include <android/hardware/graphics/composer/2.1/IComposer.h>
#include <composer-passthrough/2.1/HwcLoader.h>

using android::hardware::graphics::composer::V2_1::IComposer;
using android::hardware::graphics::composer::V2_1::passthrough::HwcLoader;

extern "C" __attribute__((visibility("default"))) IComposer* HIDL_FETCH_IComposer(const char*) {
    return HwcLoader::load();
}
