package com.lightweight.launcher.core.model

import com.lightweight.launcher.core.discovery.IntentSpec
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertSame
import org.junit.Assert.assertTrue
import org.junit.Test

class LauncherPrefsAndModelsTest {

    @Test
    fun appEntry_displayLabelUsesNonBlankCustomLabelOrFallsBackToLabel() {
        val key = ComponentKey("com.whatsapp", "com.whatsapp.Main")
        assertEquals("WhatsApp", AppEntry(key, "WhatsApp", "whatsapp", false, null).displayLabel)
        assertEquals("WhatsApp", AppEntry(key, "WhatsApp", "whatsapp", false, "").displayLabel)
        assertEquals("WhatsApp", AppEntry(key, "WhatsApp", "whatsapp", false, "   ").displayLabel)
        assertEquals("Chat", AppEntry(key, "WhatsApp", "whatsapp", false, "Chat").displayLabel)
    }

    @Test
    fun launcherPrefs_defaultsMatchContract() {
        val prefs = LauncherPrefs()
        assertEquals(6, prefs.homeAppCount)
        assertEquals(8, prefs.homeSlots.size)
        assertEquals(6, prefs.visibleHomeSlots.size)
        assertTrue(prefs.homeSlots.withIndex().all { (idx, slot) ->
            slot.index == idx && slot.key == null && slot.fallbackLabel == null
        })
        assertTrue(prefs.hiddenKeys.isEmpty())
        assertTrue(prefs.customLabels.isEmpty())
        assertEquals(TextAlignment.LEFT, prefs.alignment)
        assertEquals(1.0f, prefs.textScale, 0.0001f)
        assertFalse(prefs.boldText)
        assertFalse(prefs.showStatusBar)
        assertTrue(prefs.autoShowKeyboard)
        assertTrue(prefs.autoLaunchSingleMatch)
        assertEquals(ThemeMode.DARK_SCRIM, prefs.themeMode)
        assertNull(prefs.swipeLeftApp)
        assertNull(prefs.swipeRightApp)
        assertFalse(prefs.doubleTapToLock)
    }

    @Test
    fun launcherPrefs_clampsHomeAppCountAndSanitizesTextScale() {
        assertEquals(4, LauncherPrefs(homeAppCount = -1).homeAppCount)
        assertEquals(4, LauncherPrefs(homeAppCount = 3).homeAppCount)
        assertEquals(8, LauncherPrefs(homeAppCount = 9).homeAppCount)
        assertEquals(8, LauncherPrefs(homeAppCount = 99).homeAppCount)

        assertEquals(0.85f, LauncherPrefs(textScale = 0.1f).textScale, 0.0001f)
        assertEquals(1.4f, LauncherPrefs(textScale = 2.5f).textScale, 0.0001f)
        assertEquals(1.0f, LauncherPrefs(textScale = Float.NaN).textScale, 0.0001f)
        assertEquals(1.0f, LauncherPrefs(textScale = Float.POSITIVE_INFINITY).textScale, 0.0001f)
        assertEquals(1.0f, LauncherPrefs(textScale = Float.NEGATIVE_INFINITY).textScale, 0.0001f)

        val copied = LauncherPrefs().copy(homeAppCount = 12, textScale = Float.NaN)
        assertEquals(8, copied.homeAppCount)
        assertEquals(1.0f, copied.textScale, 0.0001f)
    }

    @Test
    fun launcherPrefs_normalizesSlotsAndDefensiveCopiesCollections() {
        val k1 = ComponentKey("com.a", "com.a.A")
        val k2 = ComponentKey("com.b", "com.b.B", 10L)
        val rawSlots = listOf(
            HomeSlot(-1, k1, "Drop"),
            HomeSlot(8, k1, "DropHigh"),
            HomeSlot(5, k1, "Old"),
            HomeSlot(5, k2, "New"),
            HomeSlot(1, null, "OrphanLabel"),
            HomeSlot(2, k1, "   ")
        )
        val hiddenInput = mutableSetOf(k1)
        val labelsInput = mutableMapOf(k1 to "Custom", k2 to "   ")

        val prefs = LauncherPrefs(
            homeAppCount = 4,
            homeSlots = rawSlots,
            hiddenKeys = hiddenInput,
            customLabels = labelsInput
        )

        hiddenInput.add(k2)
        labelsInput[k2] = "Mutated"

        assertEquals(8, prefs.homeSlots.size)
        assertEquals(4, prefs.visibleHomeSlots.size)
        assertNull(prefs.homeSlots[1].fallbackLabel)
        assertNull(prefs.homeSlots[2].fallbackLabel)
        assertEquals(k1, prefs.homeSlots[2].key)
        assertEquals(k2, prefs.homeSlots[5].key)
        assertEquals("New", prefs.homeSlots[5].fallbackLabel)

        assertEquals(setOf(k1), prefs.hiddenKeys)
        assertEquals(mapOf(k1 to "Custom"), prefs.customLabels)
    }

    @Test
    fun intentSpec_variantsEqualityAndSingletons() {
        val k = ComponentKey("com.a", "com.a.A", 10L)
        assertEquals(IntentSpec.LaunchApp(k), IntentSpec.LaunchApp(k.copy()))
        assertEquals(IntentSpec.AppDetails(k), IntentSpec.AppDetails(k.copy()))
        assertEquals(IntentSpec.UninstallPackage("com.a"), IntentSpec.UninstallPackage("com.a"))
        assertSame(IntentSpec.OpenClock, IntentSpec.OpenClock)
        assertSame(IntentSpec.OpenCalendar, IntentSpec.OpenCalendar)
        assertSame(IntentSpec.OpenWallpaperPicker, IntentSpec.OpenWallpaperPicker)
        assertSame(IntentSpec.OpenHomeSettings, IntentSpec.OpenHomeSettings)
        assertSame(IntentSpec.ExpandNotificationShade, IntentSpec.ExpandNotificationShade)
    }

    @Test
    fun launcherPrefs_sanitizesCustomLabelsByTrimmingAndDroppingBlankEntries() {
        val k1 = ComponentKey("com.a", "com.a.A")
        val k2 = ComponentKey("com.b", "com.b.B", 10L)
        val k3 = ComponentKey("com.c", "com.c.C")
        val k4 = ComponentKey("com.d", "com.d.D")
        val k5 = ComponentKey("com.e", "com.e.E")

        val input = mutableMapOf(
            k1 to "  Custom  ",
            k2 to "\tChat\n",
            k3 to "",
            k4 to "   ",
            k5 to "\t\r\n"
        )
        val prefs = LauncherPrefs(customLabels = input)
        input[k3] = "Mutated"

        assertEquals(mapOf(k1 to "Custom", k2 to "Chat"), prefs.customLabels)

        val copied = prefs.copy(customLabels = mapOf(k1 to "  Renamed  ", k2 to "  "))
        assertEquals(mapOf(k1 to "Renamed"), copied.customLabels)

        val untrimmed = LauncherPrefs(customLabels = mapOf(k1 to "  Chat  ", k2 to "   "))
        val canonical = LauncherPrefs(customLabels = mapOf(k1 to "Chat"))
        assertEquals(canonical, untrimmed)
        assertEquals(canonical.hashCode(), untrimmed.hashCode())
    }
}
