package com.lightweight.launcher.core.domain

import com.lightweight.launcher.core.model.AppEntry
import com.lightweight.launcher.core.model.ComponentKey
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class SearchReducerTest {

    private fun app(pkg: String, label: String) = AppEntry(
        key = ComponentKey(pkg, "$pkg.Main"),
        label = label,
        normalizedLabel = AppFilterSort.normalize(label),
        isSystemApp = false
    )

    @Test
    fun reduce_blankQueryWithSingleAppDoesNotAutoLaunch() {
        val wa = app("com.whatsapp", "WhatsApp")
        val state = SearchReducer.reduce(listOf(wa), "   ", autoLaunchSingleMatch = true)

        assertEquals("   ", state.query)
        assertEquals(listOf(wa), state.matches)
        assertNull(state.autoLaunchTarget)
    }

    @Test
    fun reduce_uniqueNonBlankMatchRespectsAutoLaunchFlag() {
        val wa = app("com.whatsapp", "WhatsApp")
        val tg = app("org.telegram", "Telegram")

        val enabled = SearchReducer.reduce(listOf(wa, tg), "what", autoLaunchSingleMatch = true)
        assertEquals(listOf(wa), enabled.matches)
        assertEquals(wa, enabled.autoLaunchTarget)

        val disabled = SearchReducer.reduce(listOf(wa, tg), "what", autoLaunchSingleMatch = false)
        assertEquals(listOf(wa), disabled.matches)
        assertNull(disabled.autoLaunchTarget)
    }

    @Test
    fun reduce_multiMatchAndZeroMatchAndImePrimaryTarget() {
        val wave = app("com.wave", "Wave")
        val waze = app("com.waze", "Waze")

        val multi = SearchReducer.reduce(listOf(wave, waze), "wa", autoLaunchSingleMatch = true)
        assertEquals("wa", multi.query)
        assertEquals(2, multi.matches.size)
        assertNull(multi.autoLaunchTarget)
        assertEquals(wave, SearchReducer.imePrimaryTarget(multi.matches))

        val empty = SearchReducer.reduce(listOf(wave, waze), "zzz", autoLaunchSingleMatch = true)
        assertEquals(emptyList<AppEntry>(), empty.matches)
        assertNull(empty.autoLaunchTarget)
        assertNull(SearchReducer.imePrimaryTarget(empty.matches))
    }

    @Test
    fun reduce_invisibleOnlyQueryDoesNotAutoLaunchAndReturnsAllVisibleApps() {
        val wa = app("com.whatsapp", "WhatsApp")
        val query = "\u200B\u2060 \uFEFF\u00AD"
        val state = SearchReducer.reduce(listOf(wa), query, autoLaunchSingleMatch = true)

        assertEquals(query, state.query)
        assertEquals(listOf(wa), state.matches)
        assertNull(state.autoLaunchTarget)
    }

    @Test
    fun reduce_matchesAndAutoLaunchesWithZeroWidthCharsInQueryAndLabel() {
        val wa = app("com.whatsapp", "\uFEFFWh\u200Bats\u00ADApp\u2060")
        val cafe = app("com.cafe", "Café\u200B Maps")
        val apps = listOf(wa, cafe)

        val waState = SearchReducer.reduce(apps, "\u200Bwh\u2060at\uFEFF", autoLaunchSingleMatch = true)
        assertEquals(listOf(wa), waState.matches)
        assertEquals(wa, waState.autoLaunchTarget)

        val cafeAuto = SearchReducer.reduce(apps, "  ca\u00ADfe   \u200Bmaps ", autoLaunchSingleMatch = true)
        assertEquals(listOf(cafe), cafeAuto.matches)
        assertEquals(cafe, cafeAuto.autoLaunchTarget)

        val cafeNoAuto = SearchReducer.reduce(apps, "  ca\u00ADfe   \u200Bmaps ", autoLaunchSingleMatch = false)
        assertEquals(listOf(cafe), cafeNoAuto.matches)
        assertNull(cafeNoAuto.autoLaunchTarget)
    }

    @Test
    fun reduce_emptyCatalogPrefixFirstImeTargetAndCustomLabelSearch() {
        val emptyState = SearchReducer.reduce(emptyList(), "what", autoLaunchSingleMatch = true)
        assertEquals(emptyList<AppEntry>(), emptyState.matches)
        assertNull(emptyState.autoLaunchTarget)
        assertNull(SearchReducer.imePrimaryTarget(emptyState.matches))

        val bitget = app("com.bitget", "Bitget Wallet")
        val wave = app("com.wave", "Wave")
        val multi = SearchReducer.reduce(listOf(bitget, wave), "wa", autoLaunchSingleMatch = true)
        assertEquals(listOf(wave, bitget), multi.matches)
        assertNull(multi.autoLaunchTarget)
        assertEquals(wave, SearchReducer.imePrimaryTarget(multi.matches))

        val renamed = AppEntry(
            key = ComponentKey("com.whatsapp", "com.whatsapp.Main"),
            label = "WhatsApp",
            normalizedLabel = "chat",
            isSystemApp = false,
            customLabel = "Chat"
        )
        val customMatch = SearchReducer.reduce(listOf(renamed), "chat", autoLaunchSingleMatch = true)
        assertEquals(listOf(renamed), customMatch.matches)
        assertEquals(renamed, customMatch.autoLaunchTarget)

        val oldLabelNoMatch = SearchReducer.reduce(listOf(renamed), "what", autoLaunchSingleMatch = true)
        assertEquals(emptyList<AppEntry>(), oldLabelNoMatch.matches)
        assertNull(oldLabelNoMatch.autoLaunchTarget)
    }
}
