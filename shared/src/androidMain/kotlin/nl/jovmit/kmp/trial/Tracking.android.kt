package nl.jovmit.kmp.trial

import android.os.Build

actual fun getDeviceId(): String {
  return Build.DEVICE
}

actual fun deviceNameProvider(block: (String) -> Unit) {
  block(Build.BRAND)
}