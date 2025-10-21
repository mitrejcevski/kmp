package nl.jovmit.kmp.trial

import platform.UIKit.UIDevice

actual fun getDeviceId(): String {
  return UIDevice.currentDevice.identifierForVendor?.UUIDString ?: ""
}

actual fun deviceNameProvider(block: (String) -> Unit) {
  block(UIDevice.currentDevice.name)
}

class DeviceUtils {

  val deviceId: String = getDeviceId()

  fun deviceName(block: (String) -> Unit) = deviceNameProvider(block)
}