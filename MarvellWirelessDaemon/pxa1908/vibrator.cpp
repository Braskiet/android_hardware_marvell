/* Vibrator HAL on the timed_output driver: on for a time, off. The framework does the rest. */
#define LOG_TAG "vibrator-grandprimevelte"
#include <aidl/android/hardware/vibrator/BnVibrator.h>
#include <android-base/file.h>
#include <android-base/logging.h>
#include <android/binder_manager.h>
#include <android/binder_process.h>
#include <algorithm>
#include <chrono>

using namespace aidl::android::hardware::vibrator;
using ndk::ScopedAStatus;

// The motor needs this long to be felt at all. The framework asks for 10 to 30 ms for a key press.
constexpr int32_t kShortest = 50;
static std::chrono::steady_clock::time_point shortest_end;

static ScopedAStatus enable(int32_t ms) {
    if (!android::base::WriteStringToFile(std::to_string(ms), "/sys/class/timed_output/vibrator/enable")) {
        PLOG(ERROR) << "cannot switch the vibrator";
        return ScopedAStatus::fromExceptionCode(EX_ILLEGAL_STATE);
    }
    return ScopedAStatus::ok();
}

class Vibrator : public BnVibrator {
    ScopedAStatus getCapabilities(int32_t* caps) override { *caps = 0; return ScopedAStatus::ok(); }
    ScopedAStatus off() override {
        // a short pulse is still running: the kernel timer ends it
        if (std::chrono::steady_clock::now() < shortest_end) return ScopedAStatus::ok();
        return enable(0);
    }
    ScopedAStatus on(int32_t ms, const std::shared_ptr<IVibratorCallback>& callback) override {
        if (callback) return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION);
        if (ms <= 0) return enable(0);
        shortest_end = std::chrono::steady_clock::now() + std::chrono::milliseconds(kShortest);
        return enable(std::max(ms, kShortest));
    }
    ScopedAStatus getSupportedEffects(std::vector<Effect>* v) override { v->clear(); return ScopedAStatus::ok(); }
    ScopedAStatus getSupportedPrimitives(std::vector<CompositePrimitive>* v) override { v->clear(); return ScopedAStatus::ok(); }
    ScopedAStatus getSupportedAlwaysOnEffects(std::vector<Effect>* v) override { v->clear(); return ScopedAStatus::ok(); }
    ScopedAStatus getSupportedBraking(std::vector<Braking>* v) override { v->clear(); return ScopedAStatus::ok(); }
    ScopedAStatus perform(Effect, EffectStrength, const std::shared_ptr<IVibratorCallback>&, int32_t*) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
    ScopedAStatus setAmplitude(float) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
    ScopedAStatus setExternalControl(bool) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
    ScopedAStatus getCompositionDelayMax(int32_t*) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
    ScopedAStatus getCompositionSizeMax(int32_t*) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
    ScopedAStatus getPrimitiveDuration(CompositePrimitive, int32_t*) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
    ScopedAStatus compose(const std::vector<CompositeEffect>&, const std::shared_ptr<IVibratorCallback>&) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
    ScopedAStatus alwaysOnEnable(int32_t, Effect, EffectStrength) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
    ScopedAStatus alwaysOnDisable(int32_t) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
    ScopedAStatus getResonantFrequency(float*) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
    ScopedAStatus getQFactor(float*) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
    ScopedAStatus getFrequencyResolution(float*) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
    ScopedAStatus getFrequencyMinimum(float*) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
    ScopedAStatus getBandwidthAmplitudeMap(std::vector<float>*) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
    ScopedAStatus getPwlePrimitiveDurationMax(int32_t*) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
    ScopedAStatus getPwleCompositionSizeMax(int32_t*) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
    ScopedAStatus composePwle(const std::vector<PrimitivePwle>&, const std::shared_ptr<IVibratorCallback>&) override { return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION); }
};

int main() {
    ABinderProcess_setThreadPoolMaxThreadCount(0);
    std::shared_ptr<Vibrator> vibrator = ndk::SharedRefBase::make<Vibrator>();
    const std::string name = std::string(Vibrator::descriptor) + "/default";
    CHECK_EQ(AServiceManager_addService(vibrator->asBinder().get(), name.c_str()), STATUS_OK);
    ABinderProcess_joinThreadPool();
    return EXIT_FAILURE;
}
