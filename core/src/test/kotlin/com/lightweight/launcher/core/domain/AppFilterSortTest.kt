package com.lightweight.launcher.core.domain

import com.lightweight.launcher.core.model.AppEntry
import com.lightweight.launcher.core.model.ComponentKey
import com.lightweight.launcher.core.model.LauncherPrefs
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertSame
import org.junit.Assert.assertTrue
import org.junit.Test
import java.util.Locale

class AppFilterSortTest {

    private fun app(
        pkg: String,
        label: String,
        cls: String = "$pkg.Main",
        userSerial: Long = 0L,
        normalizedLabel: String = AppFilterSort.normalize(label),
        isSystemApp: Boolean = false,
        customLabel: String? = null,
        isHidden: Boolean = false
    ) = AppEntry(
        key = ComponentKey(pkg, cls, userSerial),
        label = label,
        normalizedLabel = normalizedLabel,
        isSystemApp = isSystemApp,
        customLabel = customLabel,
        isHidden = isHidden
    )

    @Test
    fun normalize_blankAndWhitespaceCollapse() {
        assertEquals("", AppFilterSort.normalize(""))
        assertEquals("", AppFilterSort.normalize("  \t\n "))
        assertEquals("google maps", AppFilterSort.normalize("  Google   Maps\t"))
    }

    @Test
    fun normalize_latinDiacritics() {
        assertEquals("cafe", AppFilterSort.normalize("Café"))
        assertEquals("naive", AppFilterSort.normalize("naïve"))
        assertEquals("creme brulee", AppFilterSort.normalize("Crème Brûlée"))
    }

    @Test
    fun normalize_polishLWithStroke() {
        assertEquals("lodz", AppFilterSort.normalize("Łódź"))
        assertEquals("lodz", AppFilterSort.normalize("łódź"))
        assertEquals("lukasz", AppFilterSort.normalize("Łukasz"))
    }

    @Test
    fun normalize_turkishLocaleSafety() {
        val original = Locale.getDefault()
        try {
            Locale.setDefault(Locale.forLanguageTag("tr-TR"))
            assertEquals("istanbul", AppFilterSort.normalize("İstanbul"))
            assertEquals("izmir", AppFilterSort.normalize("İzmir"))
            assertEquals("instagram", AppFilterSort.normalize("INSTAGRAM"))
        } finally {
            Locale.setDefault(original)
        }
    }

    @Test
    fun normalize_preservesJapaneseDakutenThaiVowelsCjkHangulAndSymbols() {
        val appJp = AppFilterSort.normalize("アプリ")
        assertTrue("Expected handakuten preserved, got $appJp", appJp.contains('\u309A'))
        val gaJp = AppFilterSort.normalize("ガ")
        assertTrue("Expected dakuten preserved, got $gaJp", gaJp.contains('\u3099'))
        assertEquals("สวัสดี", AppFilterSort.normalize("สวัสดี"))
        assertEquals("微信", AppFilterSort.normalize("微信"))
        assertTrue(AppFilterSort.normalize("한글").isNotEmpty())
        assertEquals("1password", AppFilterSort.normalize("1Password"))
        assertEquals("c++ / 2.0", AppFilterSort.normalize("C++ / 2.0"))
    }

    @Test
    fun sortAlphabetical_unicodeAndTieBreakers() {
        val lukasz = app("com.pl", "Łukasz")
        val maps = app("com.maps", "Maps")
        val kaka = app("com.kaka", "Kaka")
        val workWa = app("com.whatsapp", "WhatsApp", userSerial = 10L)
        val personalWa = app("com.whatsapp", "WhatsApp", userSerial = 0L)
        val cafePlain = app("com.cafe1", "Cafe")
        val cafeAccent = app("com.cafe2", "Café")

        val sorted = AppFilterSort.sortAlphabetical(
            listOf(maps, lukasz, workWa, cafeAccent, kaka, personalWa, cafePlain)
        )

        assertEquals(
            listOf(cafePlain, cafeAccent, kaka, lukasz, maps, personalWa, workWa),
            sorted
        )
    }

    @Test
    fun sortAlphabetical_withCustomLabelsRepositionsEntry() {
        val wa = app("com.whatsapp", "WhatsApp")
        val alpha = app("com.alpha", "Alpha")
        val sorted = AppFilterSort.sortAlphabetical(
            apps = listOf(wa, alpha),
            customLabels = mapOf(wa.key to "00 Chat")
        )

        assertEquals(wa.key, sorted[0].key)
        assertEquals("00 Chat", sorted[0].displayLabel)
        assertEquals("00 chat", sorted[0].normalizedLabel)
    }

    @Test
    fun visibleDrawerApps_mergesPrefsAndOverridesStaleSnapshotFlags() {
        val wa = app("com.whatsapp", "WhatsApp", customLabel = "Stale", isHidden = true)
        val tg = app("org.telegram", "Telegram")
        val prefs = LauncherPrefs(
            hiddenKeys = setOf(tg.key),
            customLabels = mapOf(wa.key to "Messages")
        )

        val visible = AppFilterSort.visibleDrawerApps(listOf(wa, tg), prefs, includeHidden = false)
        assertEquals(1, visible.size)
        assertEquals(wa.key, visible[0].key)
        assertEquals("Messages", visible[0].displayLabel)
        assertFalse(visible[0].isHidden)

        val all = AppFilterSort.visibleDrawerApps(listOf(wa, tg), prefs, includeHidden = true)
        assertEquals(2, all.size)
        assertEquals(listOf("Messages", "Telegram"), all.map { it.displayLabel })
        assertTrue(all[1].isHidden)
    }

    @Test
    fun filterApps_blankQueryAndPrefixBeforeSubstring() {
        val bitget = app("com.bitget", "Bitget Wallet")
        val waze = app("com.waze", "Waze")
        val wave = app("com.wave", "Wave")
        val whatsapp = app("com.whatsapp", "WhatsApp")
        val sorted = AppFilterSort.sortAlphabetical(listOf(bitget, whatsapp, waze, wave))

        assertEquals(sorted, AppFilterSort.filterApps(sorted, "   "))
        assertEquals(
            listOf(wave, waze, bitget),
            AppFilterSort.filterApps(sorted, "wa")
        )
    }

    @Test
    fun filterApps_matchesDiacriticsAndCustomLabelDespiteStaleNormalizedLabel() {
        val cafe = app("com.cafe", "Café", normalizedLabel = "")
        val wa = app("com.whatsapp", "WhatsApp", normalizedLabel = "whatsapp", customLabel = "Chat")

        assertEquals(listOf(cafe), AppFilterSort.filterApps(listOf(cafe, wa), "cafe"))
        assertEquals(listOf(wa), AppFilterSort.filterApps(listOf(cafe, wa), "chat"))
    }

    @Test
    fun normalize_stripsZeroWidthAndInvisibleFormatChars() {
        assertEquals("maps", AppFilterSort.normalize("\u200BMaps"))
        assertEquals("maps", AppFilterSort.normalize("Ma\u200Bps"))
        assertEquals("maps", AppFilterSort.normalize("Maps\u200B"))

        assertEquals("maps", AppFilterSort.normalize("\u2060Maps"))
        assertEquals("maps", AppFilterSort.normalize("Ma\u2060ps"))
        assertEquals("maps", AppFilterSort.normalize("Maps\u2060"))

        assertEquals("maps", AppFilterSort.normalize("\uFEFFMaps"))
        assertEquals("maps", AppFilterSort.normalize("Ma\uFEFFps"))
        assertEquals("maps", AppFilterSort.normalize("Maps\uFEFF"))

        assertEquals("maps", AppFilterSort.normalize("\u00ADMaps"))
        assertEquals("maps", AppFilterSort.normalize("Ma\u00ADps"))
        assertEquals("maps", AppFilterSort.normalize("Maps\u00AD"))

        assertEquals("", AppFilterSort.normalize("\u200B\u2060\uFEFF\u00AD"))
        assertEquals("", AppFilterSort.normalize("  \u200B \t \u00AD \uFEFF "))

        assertEquals("cafe maps", AppFilterSort.normalize("\uFEFF  C\u200Bafé   \u2060  M\u00ADaps \u200B "))
        assertEquals("lodz", AppFilterSort.normalize("Ł\u200Bód\u00ADź"))
        assertEquals("e", AppFilterSort.normalize("e\u200B\u0301"))

        val jp = AppFilterSort.normalize("\u200Bアプ\u00ADリ")
        assertTrue("Expected handakuten preserved, got $jp", jp.contains('\u309A'))
    }

    @Test
    fun filterApps_handlesZeroWidthCharsInLabelsAndQueriesAndRenamedApps() {
        val waInvisible = app("com.whatsapp", "\uFEFFWh\u200Bats\u00ADApp\u2060")
        val cafeInvisible = app("com.cafe", "C\u200Bafé\u00AD  M\u2060aps")
        val invisibleCatalog = listOf(waInvisible, cafeInvisible)

        assertEquals(listOf(waInvisible), AppFilterSort.filterApps(invisibleCatalog, "what"))
        assertEquals(listOf(cafeInvisible), AppFilterSort.filterApps(invisibleCatalog, "cafe maps"))

        val waClean = app("com.whatsapp", "WhatsApp")
        val cafeClean = app("com.cafe", "Café Maps")
        val cleanCatalog = listOf(waClean, cafeClean)

        assertEquals(listOf(waClean), AppFilterSort.filterApps(cleanCatalog, "\u200Bwh\u2060at\uFEFF"))
        assertEquals(listOf(cafeClean), AppFilterSort.filterApps(cleanCatalog, "\u00ADca\u200Bfé   \u2060maps"))
        assertEquals(cleanCatalog, AppFilterSort.filterApps(cleanCatalog, "\u200B\u2060 \uFEFF\u00AD"))
        assertEquals(emptyList<AppEntry>(), AppFilterSort.filterApps(emptyList(), "what"))

        val renamed = app("com.whatsapp", "WhatsApp", normalizedLabel = "whatsapp", customLabel = "Chat")
        assertEquals(listOf(renamed), AppFilterSort.filterApps(listOf(renamed), "chat"))
        assertEquals(emptyList<AppEntry>(), AppFilterSort.filterApps(listOf(renamed), "what"))

        // Guard against AndroidAppCatalog passing unnormalized label.lowercase()
        val naiveCafe = app("com.cafe.naive", "Café", normalizedLabel = "café")
        val naivePadded = app("com.maps.naive", "  Maps  ", normalizedLabel = "  maps  ")
        assertEquals(listOf(naiveCafe), AppFilterSort.filterApps(listOf(naiveCafe, naivePadded), "cafe"))
        assertEquals(listOf(naivePadded), AppFilterSort.filterApps(listOf(naiveCafe, naivePadded), "maps"))
    }

    @Test
    fun sortAlphabetical_tieBreakersEmptyAndPrecomputedNormalizedLabelAndCustomLabels() {
        assertEquals(emptyList<AppEntry>(), AppFilterSort.sortAlphabetical(emptyList()))

        val alpha = app("com.alpha", "Alpha")
        val beta = app("com.beta", "Beta")
        val cafePlain = app("com.z", "Cafe")
        val cafeAccent = app("com.a", "Café")
        val camAndroidA = app("com.android.camera", "Camera", cls = "com.cam.ActivityA", userSerial = 0L)
        val camGoogleA = app("com.google.camera", "Camera", cls = "com.cam.ActivityA", userSerial = 0L)
        val camGoogleB = app("com.google.camera", "Camera", cls = "com.cam.ActivityB", userSerial = 0L)
        val camGoogleBWork = app("com.google.camera", "Camera", cls = "com.cam.ActivityB", userSerial = 10L)

        val tieSorted = AppFilterSort.sortAlphabetical(
            listOf(camGoogleBWork, beta, camGoogleA, cafeAccent, camGoogleB, alpha, camAndroidA, cafePlain)
        )
        assertEquals(
            listOf(alpha, beta, cafePlain, cafeAccent, camAndroidA, camGoogleA, camGoogleB, camGoogleBWork),
            tieSorted
        )
        // Verify original AppEntry instances remain uncopied when customLabels is empty
        assertSame(alpha, tieSorted[0])
        assertSame(camGoogleBWork, tieSorted[7])

        // Empty vs precomputed normalizedLabel and naive label.lowercase() fallback
        val cafeEmptyNorm = app("com.cafe.empty", "Café", normalizedLabel = "")
        val cafePrecomputed = app("com.cafe.pre", "Café", normalizedLabel = "cafe")
        val cafeNaive = app("com.cafe.naive", "Café", normalizedLabel = "café")
        val zebra = app("com.zebra", "Zebra")
        assertEquals(
            listOf(alpha, cafeEmptyNorm, zebra),
            AppFilterSort.sortAlphabetical(listOf(zebra, cafeEmptyNorm, alpha))
        )
        assertEquals(
            listOf(alpha, cafePrecomputed, zebra),
            AppFilterSort.sortAlphabetical(listOf(zebra, cafePrecomputed, alpha))
        )
        assertEquals(
            listOf(alpha, cafeNaive, zebra),
            AppFilterSort.sortAlphabetical(listOf(zebra, cafeNaive, alpha))
        )

        // Pre-set customLabel with stale normalizedLabel when customLabels map is empty
        val preCustom = app("com.whatsapp", "WhatsApp", normalizedLabel = "whatsapp", customLabel = "00 Chat")
        val preCustomSorted = AppFilterSort.sortAlphabetical(listOf(alpha, preCustom))
        assertEquals(listOf(preCustom, alpha), preCustomSorted)
        assertSame(preCustom, preCustomSorted[0])
        assertSame(alpha, preCustomSorted[1])

        // Blank customLabels override clears existing customLabel and restores base label sort
        val clearedSorted = AppFilterSort.sortAlphabetical(
            apps = listOf(preCustom, alpha),
            customLabels = mapOf(preCustom.key to "   ")
        )
        assertEquals(listOf(alpha.key, preCustom.key), clearedSorted.map { it.key })
        assertSame(alpha, clearedSorted[0])
        assertEquals("WhatsApp", clearedSorted[1].displayLabel)
        assertEquals("whatsapp", clearedSorted[1].normalizedLabel)
    }

    @Test
    fun visibleDrawerApps_emptyReordersCustomLabelsAndIgnoresBlankCustomLabel() {
        assertEquals(emptyList<AppEntry>(), AppFilterSort.visibleDrawerApps(emptyList(), LauncherPrefs()))

        val alpha = app("com.alpha", "Alpha")
        val wa = app("com.whatsapp", "WhatsApp", normalizedLabel = "stale", customLabel = "Old")
        val prefs = LauncherPrefs(customLabels = mapOf(wa.key to "  00 Chat  "))

        val renamed = AppFilterSort.visibleDrawerApps(listOf(alpha, wa), prefs)
        assertEquals(listOf(wa.key, alpha.key), renamed.map { it.key })
        assertEquals("00 Chat", renamed[0].displayLabel)
        assertEquals("00 chat", renamed[0].normalizedLabel)

        // Clearing customLabels in prefs removes stale customLabel and repairs stale normalizedLabel
        val reverted = AppFilterSort.visibleDrawerApps(listOf(wa, alpha), LauncherPrefs())
        assertEquals(listOf(alpha.key, wa.key), reverted.map { it.key })
        assertEquals("WhatsApp", reverted[1].displayLabel)
        assertEquals("whatsapp", reverted[1].normalizedLabel)
    }

    @Test
    fun largeCatalog500_sortAndFilterPerformanceSanity() {
        val entries = ArrayList<AppEntry>(500)
        val hiddenKeys = HashSet<ComponentKey>()
        val customLabels = HashMap<ComponentKey, String>()
        for (i in 499 downTo 0) {
            val serial = if (i % 2 == 0) 0L else 10L
            val label = when (i % 5) {
                0 -> "Café App $i"
                1 -> "Łukasz Tool $i"
                2 -> "\u200BZero\u00ADWidth $i"
                3 -> "Zeta App $i"
                else -> "Alpha App $i"
            }
            val entry = AppEntry(
                key = ComponentKey("com.pkg$i", "com.pkg$i.Main", serial),
                label = label,
                normalizedLabel = label.lowercase(Locale.ROOT),
                isSystemApp = i % 10 == 0
            )
            entries.add(entry)
            if (i < 25) hiddenKeys.add(entry.key)
            if (i in 25 until 75) customLabels[entry.key] = "00Pinned $i"
        }
        val prefs = LauncherPrefs(hiddenKeys = hiddenKeys, customLabels = customLabels)

        val startNs = System.nanoTime()
        val visible = AppFilterSort.visibleDrawerApps(entries, prefs, includeHidden = false)
        val sortedDirect = AppFilterSort.sortAlphabetical(entries, customLabels)
        val filtered = AppFilterSort.filterApps(visible, "cafe")
        val elapsedMs = (System.nanoTime() - startNs) / 1_000_000L

        assertEquals(475, visible.size)
        assertEquals(500, sortedDirect.size)
        assertTrue("Expected 500-app sort+filter < 1000 ms, took ${elapsedMs}ms", elapsedMs < 1000L)
        assertTrue(filtered.isNotEmpty())
        assertTrue(filtered.all { it.normalizedLabel.contains("cafe") })
        for (pair in visible.zipWithNext()) {
            assertTrue(
                "Out-of-order pair: ${pair.first.normalizedLabel} vs ${pair.second.normalizedLabel}",
                pair.first.normalizedLabel <= pair.second.normalizedLabel
            )
        }
    }
}
