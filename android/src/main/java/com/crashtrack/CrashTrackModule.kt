package com.crashtrack

import com.facebook.react.bridge.ReactApplicationContext
import com.facebook.react.module.annotations.ReactModule

@ReactModule(name = CrashTrackModule.NAME)
class CrashTrackModule(reactContext: ReactApplicationContext) :
  NativeCrashTrackSpec(reactContext) {

  override fun getName(): String {
    return NAME
  }

  // Example method
  // See https://reactnative.dev/docs/native-modules-android
  override fun multiply(a: Double, b: Double): Double {
    return a * b
  }

  companion object {
    const val NAME = "CrashTrack"
  }
}
