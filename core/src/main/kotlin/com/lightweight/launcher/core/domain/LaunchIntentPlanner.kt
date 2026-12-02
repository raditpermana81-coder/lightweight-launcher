package com.lightweight.launcher.core.domain

import com.lightweight.launcher.core.discovery.IntentSpec
import com.lightweight.launcher.core.model.AppEntry
import com.lightweight.launcher.core.model.ComponentKey

object LaunchIntentPlanner {

    fun planLaunch(entry: AppEntry): IntentSpec.LaunchApp = IntentSpec.LaunchApp(entry.key)

    fun planLaunch(key: ComponentKey): IntentSpec.LaunchApp = IntentSpec.LaunchApp(key)

    fun planDetails(entry: AppEntry): IntentSpec.AppDetails = IntentSpec.AppDetails(entry.key)

    fun planDetails(key: ComponentKey): IntentSpec.AppDetails = IntentSpec.AppDetails(key)

    fun planUninstall(entry: AppEntry): IntentSpec.UninstallPackage? {
        return if (entry.isSystemApp) null else IntentSpec.UninstallPackage(entry.key.packageName)
    }
}
