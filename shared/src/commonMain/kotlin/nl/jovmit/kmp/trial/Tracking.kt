package nl.jovmit.kmp.trial

expect fun getDeviceId(): String

expect fun deviceNameProvider(block: (String) -> Unit)