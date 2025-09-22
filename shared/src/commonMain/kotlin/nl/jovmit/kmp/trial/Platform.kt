package nl.jovmit.kmp.trial

interface Platform {
    val name: String
}

expect fun getPlatform(): Platform