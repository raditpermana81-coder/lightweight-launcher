package com.lightweight.launcher.core.domain

import com.lightweight.launcher.core.discovery.IntentSpec
import com.lightweight.launcher.core.model.AppEntry
import com.lightweight.launcher.core.model.ComponentKey
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class LaunchIntentPlannerTest {

    @Test
    fun planLaunchAndDetails_preserveMultiProfileComponentKey() {
        val workKey = ComponentKey("com.whatsapp", "com.whatsapp.Main", 10L)
        val entry = AppEntry(workKey, "WhatsApp", "whatsapp", isSystemApp = false)

        assertEquals(IntentSpec.LaunchApp(workKey), LaunchIntentPlanner.planLaunch(entry))
        assertEquals(IntentSpec.LaunchApp(workKey), LaunchIntentPlanner.planLaunch(workKey))
        assertEquals(IntentSpec.AppDetails(workKey), LaunchIntentPlanner.planDetails(entry))
        assertEquals(IntentSpec.AppDetails(workKey), LaunchIntentPlanner.planDetails(workKey))
    }

    @Test
    fun planUninstall_protectsSystemAppsAndAllowsUserApps() {
        val userApp = AppEntry(
            key = ComponentKey("com.user.app", "com.user.app.Main"),
            label = "User App",
            normalizedLabel = "user app",
            isSystemApp = false
        )
        val systemApp = AppEntry(
            key = ComponentKey("com.android.settings", "com.android.settings.Settings"),
            label = "Settings",
            normalizedLabel = "settings",
            isSystemApp = true
        )

        assertEquals(
            IntentSpec.UninstallPackage("com.user.app"),
            LaunchIntentPlanner.planUninstall(userApp)
        )
        assertNull(LaunchIntentPlanner.planUninstall(systemApp))
    }
}
