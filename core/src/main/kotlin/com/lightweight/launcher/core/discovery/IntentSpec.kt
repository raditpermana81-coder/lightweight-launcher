package com.lightweight.launcher.core.discovery

import com.lightweight.launcher.core.model.ComponentKey

sealed interface IntentSpec {
    data class LaunchApp(val key: ComponentKey) : IntentSpec
    data class AppDetails(val key: ComponentKey) : IntentSpec
    data class UninstallPackage(val packageName: String) : IntentSpec
    data object OpenClock : IntentSpec
    data object OpenCalendar : IntentSpec
    data object OpenWallpaperPicker : IntentSpec
    data object OpenHomeSettings : IntentSpec
    data object ExpandNotificationShade : IntentSpec
}
