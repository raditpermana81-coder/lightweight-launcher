package com.lightweight.launcher.core.domain

import com.lightweight.launcher.core.model.AppEntry
import com.lightweight.launcher.core.model.ComponentKey
import com.lightweight.launcher.core.model.LauncherPrefs
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class FavoritesStoreTest {

    private fun app(pkg: String, label: String, customLabel: String? = null, userSerial: Long = 0L) =
        AppEntry(
            key = ComponentKey(pkg, "$pkg.Main", userSerial),
            label = label,
            normalizedLabel = AppFilterSort.normalize(label),
            isSystemApp = false,
            customLabel = customLabel
        )

    @Test
    fun setHomeAppCount_clampsAndPreservesAllEightSlots() {
        val k0 = app("com.a0", "Zero")
        val k4 = app("com.a4", "Four")
        val k5 = app("com.a5", "Five")

        var prefs = LauncherPrefs(homeAppCount = 6)
        prefs = FavoritesStore.assignSlot(prefs, 0, k0)
        prefs = FavoritesStore.assignSlot(prefs, 4, k4)
        prefs = FavoritesStore.assignSlot(prefs, 5, k5)

        val tooLow = FavoritesStore.setHomeAppCount(prefs, 2)
        assertEquals(4, tooLow.homeAppCount)
        assertEquals(8, tooLow.homeSlots.size)
        assertEquals(4, tooLow.visibleHomeSlots.size)
        // Lowering from 6 to 4 preserves slots 4..5 in backing homeSlots
        assertEquals(k4.key, tooLow.homeSlots[4].key)
        assertEquals(k5.key, tooLow.homeSlots[5].key)

        val restored = FavoritesStore.setHomeAppCount(tooLow, 6)
        assertEquals(6, restored.homeAppCount)
        assertEquals(6, restored.visibleHomeSlots.size)
        assertEquals(k0.key, restored.visibleHomeSlots[0].key)
        assertEquals(k4.key, restored.visibleHomeSlots[4].key)
        assertEquals(k5.key, restored.visibleHomeSlots[5].key)

        val tooHigh = FavoritesStore.setHomeAppCount(restored, 12)
        assertEquals(8, tooHigh.homeAppCount)
        assertEquals(8, tooHigh.homeSlots.size)
        assertEquals(8, tooHigh.visibleHomeSlots.size)
    }

    @Test
    fun assignSlot_usesDisplayLabelAndIgnoresOutOfVisibleRange() {
        val wa = app("com.whatsapp", "WhatsApp", customLabel = "Chat")
        val base = LauncherPrefs(homeAppCount = 4)

        val updated = FavoritesStore.assignSlot(base, 3, wa)
        assertEquals(8, updated.homeSlots.size)
        assertEquals(wa.key, updated.homeSlots[3].key)
        assertEquals("Chat", updated.homeSlots[3].fallbackLabel)

        assertEquals(updated, FavoritesStore.assignSlot(updated, -1, wa))
        assertEquals(updated, FavoritesStore.assignSlot(updated, 4, wa))
        assertEquals(updated, FavoritesStore.assignSlot(updated, 8, wa))
    }

    @Test
    fun clearSlot_clearsTargetAndIgnoresOutOfVisibleRange() {
        val a0 = app("com.a0", "Zero")
        val a1 = app("com.a1", "One")
        val a5 = app("com.a5", "Five")
        var prefs = LauncherPrefs(homeAppCount = 6)
        prefs = FavoritesStore.assignSlot(prefs, 0, a0)
        prefs = FavoritesStore.assignSlot(prefs, 1, a1)
        prefs = FavoritesStore.assignSlot(prefs, 5, a5)

        val cleared = FavoritesStore.clearSlot(prefs, 0)
        assertEquals(8, cleared.homeSlots.size)
        assertNull(cleared.homeSlots[0].key)
        assertNull(cleared.homeSlots[0].fallbackLabel)
        assertEquals(a1.key, cleared.homeSlots[1].key)
        assertEquals(a5.key, cleared.homeSlots[5].key)

        val lowered = FavoritesStore.setHomeAppCount(cleared, 4)
        assertEquals(lowered, FavoritesStore.clearSlot(lowered, -1))
        assertEquals(lowered, FavoritesStore.clearSlot(lowered, 4))
    }

    @Test
    fun renameApp_trimsSyncsSlotFallbackAndRemovesBlankOrNull() {
        val wa = app("com.whatsapp", "WhatsApp")
        val tg = app("org.telegram", "Telegram")
        val workWa = app("com.whatsapp", "WhatsApp", userSerial = 10L)

        var prefs = LauncherPrefs(homeAppCount = 6)
        prefs = FavoritesStore.assignSlot(prefs, 0, wa)
        prefs = FavoritesStore.assignSlot(prefs, 1, tg)
        prefs = FavoritesStore.assignSlot(prefs, 3, wa)
        prefs = FavoritesStore.assignSlot(prefs, 5, workWa)

        prefs = FavoritesStore.renameApp(prefs, wa.key, "  Chat  ")
        assertEquals("Chat", prefs.customLabels[wa.key])
        assertEquals("Chat", prefs.homeSlots[0].fallbackLabel)
        assertEquals("Chat", prefs.homeSlots[3].fallbackLabel)
        assertEquals(tg.key, prefs.homeSlots[1].key)
        assertEquals("Telegram", prefs.homeSlots[1].fallbackLabel)
        assertNull(prefs.homeSlots[2].key)
        assertNull(prefs.homeSlots[2].fallbackLabel)
        assertEquals(workWa.key, prefs.homeSlots[5].key)
        assertEquals("WhatsApp", prefs.homeSlots[5].fallbackLabel)

        val clearedBlank = FavoritesStore.renameApp(prefs, wa.key, "   ")
        assertFalse(clearedBlank.customLabels.containsKey(wa.key))
        assertEquals(wa.key, clearedBlank.homeSlots[0].key)
        assertNull(clearedBlank.homeSlots[0].fallbackLabel)
        assertEquals(wa.key, clearedBlank.homeSlots[3].key)
        assertNull(clearedBlank.homeSlots[3].fallbackLabel)
        assertEquals("Telegram", clearedBlank.homeSlots[1].fallbackLabel)
        assertNull(clearedBlank.homeSlots[2].fallbackLabel)
        assertEquals("WhatsApp", clearedBlank.homeSlots[5].fallbackLabel)

        val clearedEmpty = FavoritesStore.renameApp(prefs, wa.key, "")
        assertFalse(clearedEmpty.customLabels.containsKey(wa.key))
        assertEquals(wa.key, clearedEmpty.homeSlots[0].key)
        assertNull(clearedEmpty.homeSlots[0].fallbackLabel)
        assertEquals(wa.key, clearedEmpty.homeSlots[3].key)
        assertNull(clearedEmpty.homeSlots[3].fallbackLabel)

        val clearedNull = FavoritesStore.renameApp(prefs, wa.key, null)
        assertFalse(clearedNull.customLabels.containsKey(wa.key))
        assertEquals(wa.key, clearedNull.homeSlots[0].key)
        assertNull(clearedNull.homeSlots[0].fallbackLabel)
        assertEquals(wa.key, clearedNull.homeSlots[3].key)
        assertNull(clearedNull.homeSlots[3].fallbackLabel)
        assertEquals(tg.key, clearedNull.homeSlots[1].key)
        assertEquals("Telegram", clearedNull.homeSlots[1].fallbackLabel)
        assertEquals(workWa.key, clearedNull.homeSlots[5].key)
        assertEquals("WhatsApp", clearedNull.homeSlots[5].fallbackLabel)
    }

    @Test
    fun renameApp_updatesAndClearsHiddenSlotsBeyondHomeAppCount() {
        val wa = app("com.whatsapp", "WhatsApp")
        var prefs = FavoritesStore.assignSlot(LauncherPrefs(homeAppCount = 6), 5, wa)
        prefs = FavoritesStore.setHomeAppCount(prefs, 4)

        val renamed = FavoritesStore.renameApp(prefs, wa.key, "Alias")
        assertEquals("Alias", renamed.homeSlots[5].fallbackLabel)

        val cleared = FavoritesStore.renameApp(renamed, wa.key, null)
        assertEquals(wa.key, cleared.homeSlots[5].key)
        assertNull(cleared.homeSlots[5].fallbackLabel)

        val restored = FavoritesStore.setHomeAppCount(cleared, 6)
        assertEquals(wa.key, restored.visibleHomeSlots[5].key)
        assertNull(restored.visibleHomeSlots[5].fallbackLabel)
    }

    @Test
    fun assignSlot_andRenameApp_interactionsAndOverwrite() {
        val wa = app("com.whatsapp", "WhatsApp")
        val tgCustom = app("org.telegram", "Telegram", customLabel = "TG")
        val other = app("com.other", "OtherApp")

        var prefs = FavoritesStore.assignSlot(LauncherPrefs(), 0, wa)
        assertEquals("WhatsApp", prefs.homeSlots[0].fallbackLabel)

        prefs = FavoritesStore.renameApp(prefs, wa.key, "Chat")
        assertEquals("Chat", prefs.homeSlots[0].fallbackLabel)

        prefs = FavoritesStore.renameApp(prefs, wa.key, "")
        assertEquals(wa.key, prefs.homeSlots[0].key)
        assertNull(prefs.homeSlots[0].fallbackLabel)

        prefs = FavoritesStore.assignSlot(prefs, 0, wa)
        assertEquals("WhatsApp", prefs.homeSlots[0].fallbackLabel)

        prefs = FavoritesStore.assignSlot(prefs, 0, tgCustom)
        assertEquals(tgCustom.key, prefs.homeSlots[0].key)
        assertEquals("TG", prefs.homeSlots[0].fallbackLabel)

        val renamedOther = FavoritesStore.renameApp(prefs, other.key, "Other")
        assertEquals("Other", renamedOther.customLabels[other.key])
        assertEquals(prefs.homeSlots, renamedOther.homeSlots)
    }

    @Test
    fun setHidden_togglesIdempotently() {
        val k = ComponentKey("com.a", "com.a.A")
        val hidden = FavoritesStore.setHidden(LauncherPrefs(), k, true)
        assertTrue(k in hidden.hiddenKeys)
        assertEquals(hidden, FavoritesStore.setHidden(hidden, k, true))

        val unhidden = FavoritesStore.setHidden(hidden, k, false)
        assertFalse(k in unhidden.hiddenKeys)
        assertEquals(unhidden, FavoritesStore.setHidden(unhidden, k, false))
    }

    @Test
    fun pruneMissingApps_cleansUninstalledKeysAndGuardsEmptySet() {
        val keep = app("com.keep", "Keep")
        val gone = app("com.gone", "Gone", userSerial = 10L)

        var prefs = LauncherPrefs(
            homeAppCount = 6,
            swipeLeftApp = gone.key,
            swipeRightApp = keep.key
        )
        prefs = FavoritesStore.assignSlot(prefs, 0, keep)
        prefs = FavoritesStore.assignSlot(prefs, 5, gone)
        prefs = FavoritesStore.setHidden(prefs, keep.key, true)
        prefs = FavoritesStore.setHidden(prefs, gone.key, true)
        prefs = FavoritesStore.renameApp(prefs, keep.key, "Kept")
        prefs = FavoritesStore.renameApp(prefs, gone.key, "Removed")

        assertEquals(prefs, FavoritesStore.pruneMissingApps(prefs, emptySet()))

        val pruned = FavoritesStore.pruneMissingApps(prefs, setOf(keep.key))
        assertEquals(8, pruned.homeSlots.size)
        assertEquals(keep.key, pruned.homeSlots[0].key)
        assertNull(pruned.homeSlots[5].key)
        assertNull(pruned.homeSlots[5].fallbackLabel)
        assertEquals(setOf(keep.key), pruned.hiddenKeys)
        assertEquals(mapOf(keep.key to "Kept"), pruned.customLabels)
        assertNull(pruned.swipeLeftApp)
        assertEquals(keep.key, pruned.swipeRightApp)
    }
}
