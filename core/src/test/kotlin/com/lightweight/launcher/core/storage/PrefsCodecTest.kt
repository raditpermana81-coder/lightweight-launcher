package com.lightweight.launcher.core.storage

import com.lightweight.launcher.core.model.ComponentKey
import com.lightweight.launcher.core.model.HomeSlot
import com.lightweight.launcher.core.model.LauncherPrefs
import com.lightweight.launcher.core.model.TextAlignment
import com.lightweight.launcher.core.model.ThemeMode
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Test

class PrefsCodecTest {

    @Test
    fun roundTrip_defaultLauncherPrefs() {
        val prefs = LauncherPrefs()
        val encoded = PrefsCodec.encode(prefs)
        assertEquals(prefs, PrefsCodec.decode(encoded))
    }

    @Test
    fun roundTrip_fullPopulatedMultiProfilePrefs() {
        val k0 = ComponentKey("com.whatsapp", "com.whatsapp.Main", 0L)
        val k1 = ComponentKey("org.telegram.messenger", "org.telegram.ui.LaunchActivity", 10L)
        val k2 = ComponentKey("com.google.android.dialer", ".DialtactsActivity", 0L)
        val k3 = ComponentKey("com.android.camera2", "com.android.camera.CameraActivity", 10L)
        val k4 = ComponentKey("com.hidden.app", "com.hidden.Main", 10L)

        val prefs = LauncherPrefs(
            homeAppCount = 5,
            homeSlots = listOf(
                HomeSlot(0, k0, "WhatsApp"),
                HomeSlot(2, k1, "Telegram Work"),
                HomeSlot(6, k2, "HiddenSlot6")
            ),
            hiddenKeys = setOf(k4, k3),
            customLabels = mapOf(k0 to "Chat", k1 to "TG Work"),
            alignment = TextAlignment.CENTER,
            textScale = 1.25f,
            boldText = true,
            showStatusBar = true,
            autoShowKeyboard = false,
            autoLaunchSingleMatch = true,
            themeMode = ThemeMode.AMOLED_BLACK,
            swipeLeftApp = k2,
            swipeRightApp = k3
        )

        val decoded = PrefsCodec.decode(PrefsCodec.encode(prefs))
        assertEquals(prefs, decoded)
    }

    @Test
    fun encode_isDeterministicRegardlessOfInsertionOrder() {
        val k1 = ComponentKey("com.a", "com.a.A", 0L)
        val k2 = ComponentKey("com.b", "com.b.B", 10L)

        val p1 = LauncherPrefs(
            hiddenKeys = linkedSetOf(k2, k1),
            customLabels = linkedMapOf(k2 to "B", k1 to "A")
        )
        val p2 = LauncherPrefs(
            hiddenKeys = linkedSetOf(k1, k2),
            customLabels = linkedMapOf(k1 to "A", k2 to "B")
        )

        assertEquals(PrefsCodec.encode(p1), PrefsCodec.encode(p2))
    }

    @Test
    fun roundTrip_tortureEscapingInLabelsAndSlots() {
        val k1 = ComponentKey("com.t1", "com.t1.Main", 0L)
        val k2 = ComponentKey("com.t2", "com.t2.Main", 10L)
        val torture1 = "A=B|C\\D\nE\rF %25 %0A %7C %3D 🔥 Chat 🚀"
        val torture2 = "Café アプリ Łódź =|%\r\n\"quotes\""

        val prefs = LauncherPrefs(
            homeSlots = listOf(
                HomeSlot(0, k1, torture1),
                HomeSlot(1, k2, torture2)
            ),
            customLabels = mapOf(
                k1 to torture1,
                k2 to torture2
            )
        )

        val decoded = PrefsCodec.decode(PrefsCodec.encode(prefs))
        assertEquals(prefs, decoded)
    }

    @Test
    fun decode_resilientToNullBlankCorruptionAndFutureKeys() {
        assertEquals(LauncherPrefs(), PrefsCodec.decode(null))
        assertEquals(LauncherPrefs(), PrefsCodec.decode(""))
        assertEquals(LauncherPrefs(), PrefsCodec.decode("   \r\n\t  "))
        assertEquals(LauncherPrefs(), PrefsCodec.decode("garbled\u0000binary\n===\nno_equals"))

        val corrupted = """
            v=2
            future_key=some_value
            home_count=5
            home_count=not_an_int
            align=RIGHT
            align=JUSTIFY
            text_scale=1.2
            text_scale=NaN
            bold=1
            bold=yes
            status_bar=false
            auto_kb=0
            auto_launch=true
            theme=LIGHT_SCRIM
            theme=SEPIA
            swipe_left=0/com.left/com.left.Main
            swipe_left=broken_key
            slot=0|0/com.a
            slot=99|0/com.a/com.a.Main|OutOfRange
            slot=1|0/com.a/com.a.Main|Valid Slot
            hidden=bad_key
            hidden=10/com.hidden/com.hidden.Main
            label=0/com.a/com.a.Main
            label=0/com.a/com.a.Main|100% free %ZZ %2
        """.trimIndent().replace("\n", "\r\n")

        val decoded = PrefsCodec.decode(corrupted)
        assertEquals(5, decoded.homeAppCount)
        assertEquals(TextAlignment.RIGHT, decoded.alignment)
        assertEquals(1.2f, decoded.textScale, 0.0001f)
        assertEquals(true, decoded.boldText)
        assertEquals(false, decoded.showStatusBar)
        assertEquals(false, decoded.autoShowKeyboard)
        assertEquals(true, decoded.autoLaunchSingleMatch)
        assertEquals(ThemeMode.LIGHT_SCRIM, decoded.themeMode)
        assertEquals(ComponentKey("com.left", "com.left.Main", 0L), decoded.swipeLeftApp)
        assertEquals("Valid Slot", decoded.homeSlots[1].fallbackLabel)
        assertEquals(setOf(ComponentKey("com.hidden", "com.hidden.Main", 10L)), decoded.hiddenKeys)
        assertEquals("100% free %ZZ %2", decoded.customLabels[ComponentKey("com.a", "com.a.Main", 0L)])
    }

    @Test
    fun decode_lastValidScalarOrSlotWins() {
        val raw = """
            home_count=5
            home_count=7
            slot=0|0/com.a/com.a.A|First
            slot=0|0/com.b/com.b.B|Second
            label=0/com.a/com.a.A|Old
            label=0/com.a/com.a.A|New
        """.trimIndent()

        val decoded = PrefsCodec.decode(raw)
        assertEquals(7, decoded.homeAppCount)
        assertEquals(ComponentKey("com.b", "com.b.B", 0L), decoded.homeSlots[0].key)
        assertEquals("Second", decoded.homeSlots[0].fallbackLabel)
        assertEquals("New", decoded.customLabels[ComponentKey("com.a", "com.a.A", 0L)])
    }

    @Test
    fun roundTrip_pinnedSlotWithNullFallbackAndUntrimmedCustomLabels() {
        val k0 = ComponentKey("com.whatsapp", "com.whatsapp.Main", 0L)
        val k1 = ComponentKey("org.telegram.messenger", "org.telegram.Main", 10L)

        val prefs = LauncherPrefs(
            homeSlots = listOf(HomeSlot(0, k0, null)),
            customLabels = mapOf(k0 to "  Chat  ", k1 to "   ")
        )

        val encoded = PrefsCodec.encode(prefs)
        val decoded = PrefsCodec.decode(encoded)

        assertEquals(prefs, decoded)
        assertEquals(k0, decoded.homeSlots[0].key)
        assertNull(decoded.homeSlots[0].fallbackLabel)
        assertEquals(mapOf(k0 to "Chat"), decoded.customLabels)
        assertFalse(decoded.customLabels.containsKey(k1))
    }

    @Test
    fun decode_trimsRawCustomLabelsDropsBlankEscapesAndClampsBounds() {
        val kA = ComponentKey("com.a", "com.a.A", 0L)
        val kB = ComponentKey("com.b", "com.b.B", 0L)
        val kC = ComponentKey("com.c", "com.c.C", 0L)

        val raw = """
            home_count=2
            text_scale=9.0
            slot=0|0/com.a/com.a.A|Old
            slot=0|0/com.a/com.a.A|
            slot=1|0/com.b/com.b.B|%0A%0D
            label=0/com.a/com.a.A|  Trimmed Label  
            label=0/com.b/com.b.B|   
            label=0/com.c/com.c.C|%0A%0D
        """.trimIndent()

        val decoded = PrefsCodec.decode(raw)
        assertEquals(4, decoded.homeAppCount)
        assertEquals(1.4f, decoded.textScale, 0.0001f)
        assertEquals(kA, decoded.homeSlots[0].key)
        assertNull(decoded.homeSlots[0].fallbackLabel)
        assertEquals(kB, decoded.homeSlots[1].key)
        assertNull(decoded.homeSlots[1].fallbackLabel)
        assertEquals(mapOf(kA to "Trimmed Label"), decoded.customLabels)
        assertFalse(decoded.customLabels.containsKey(kB))
        assertFalse(decoded.customLabels.containsKey(kC))
    }
}
