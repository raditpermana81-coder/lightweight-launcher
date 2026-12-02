package com.lightweight.launcher.core.storage

import com.lightweight.launcher.core.model.ComponentKey
import com.lightweight.launcher.core.model.HomeSlot
import com.lightweight.launcher.core.model.LauncherPrefs
import com.lightweight.launcher.core.model.TextAlignment
import com.lightweight.launcher.core.model.ThemeMode

object PrefsCodec {
    private const val VERSION = 1

    fun encode(prefs: LauncherPrefs): String {
        val sb = StringBuilder(512)
        sb.append("v=").append(VERSION).append('\n')
        sb.append("home_count=").append(prefs.homeAppCount).append('\n')
        sb.append("align=").append(prefs.alignment.name).append('\n')
        sb.append("text_scale=").append(prefs.textScale).append('\n')
        sb.append("bold=").append(if (prefs.boldText) '1' else '0').append('\n')
        sb.append("status_bar=").append(if (prefs.showStatusBar) '1' else '0').append('\n')
        sb.append("auto_kb=").append(if (prefs.autoShowKeyboard) '1' else '0').append('\n')
        sb.append("auto_launch=").append(if (prefs.autoLaunchSingleMatch) '1' else '0').append('\n')
        sb.append("theme=").append(prefs.themeMode.name).append('\n')
        sb.append("double_tap=").append(if (prefs.doubleTapToLock) '1' else '0').append('\n')

        prefs.swipeLeftApp?.let {
            sb.append("swipe_left=").append(it.flatten()).append('\n')
        }
        prefs.swipeRightApp?.let {
            sb.append("swipe_right=").append(it.flatten()).append('\n')
        }

        for (slot in prefs.homeSlots) {
            val key = slot.key ?: continue
            sb.append("slot=")
                .append(slot.index)
                .append('|')
                .append(key.flatten())
                .append('|')
                .append(escape(slot.fallbackLabel ?: ""))
                .append('\n')
        }

        val sortedHidden = prefs.hiddenKeys.map { it.flatten() }.sorted()
        for (flat in sortedHidden) {
            sb.append("hidden=").append(flat).append('\n')
        }

        val sortedLabels = prefs.customLabels.entries
            .mapNotNull { (key, label) ->
                if (label.isBlank()) null else key.flatten() to label
            }
            .sortedBy { it.first }
        for ((flat, label) in sortedLabels) {
            sb.append("label=")
                .append(flat)
                .append('|')
                .append(escape(label))
                .append('\n')
        }

        return sb.toString()
    }

    fun decode(encoded: String?): LauncherPrefs {
        if (encoded.isNullOrBlank()) return LauncherPrefs()

        var homeAppCount = LauncherPrefs.DEFAULT_HOME_APP_COUNT
        var alignment = TextAlignment.LEFT
        var textScale = LauncherPrefs.DEFAULT_TEXT_SCALE
        var boldText = false
        var showStatusBar = false
        var autoShowKeyboard = true
        var autoLaunchSingleMatch = true
        var themeMode = ThemeMode.DARK_SCRIM
        var swipeLeftApp: ComponentKey? = null
        var swipeRightApp: ComponentKey? = null
        var doubleTapToLock = false
        val slots = ArrayList<HomeSlot>(LauncherPrefs.MAX_HOME_APP_COUNT)
        val hiddenKeys = LinkedHashSet<ComponentKey>()
        val customLabels = LinkedHashMap<ComponentKey, String>()

        for (rawLine in encoded.split('\n')) {
            val line = rawLine.trimEnd('\r')
            if (line.isBlank()) continue
            val eqIdx = line.indexOf('=')
            if (eqIdx <= 0) continue

            val key = line.substring(0, eqIdx).trim()
            val value = line.substring(eqIdx + 1)

            when (key) {
                "v" -> Unit // Reserved for forward-compatible schema checks
                "home_count" -> value.trim().toIntOrNull()?.let { homeAppCount = it }
                "align" -> {
                    val trimmed = value.trim()
                    TextAlignment.entries.firstOrNull { it.name == trimmed }?.let { alignment = it }
                }
                "text_scale" -> value.trim().toFloatOrNull()?.let {
                    if (it.isFinite()) textScale = it
                }
                "bold" -> parseBool(value)?.let { boldText = it }
                "status_bar" -> parseBool(value)?.let { showStatusBar = it }
                "auto_kb" -> parseBool(value)?.let { autoShowKeyboard = it }
                "auto_launch" -> parseBool(value)?.let { autoLaunchSingleMatch = it }
                "theme" -> {
                    val trimmed = value.trim()
                    ThemeMode.entries.firstOrNull { it.name == trimmed }?.let { themeMode = it }
                }
                "swipe_left" -> ComponentKey.parse(value)?.let { swipeLeftApp = it }
                "swipe_right" -> ComponentKey.parse(value)?.let { swipeRightApp = it }
                "double_tap" -> parseBool(value)?.let { doubleTapToLock = it }
                "slot" -> parseSlot(value)?.let { slots.add(it) }
                "hidden" -> ComponentKey.parse(value)?.let { hiddenKeys.add(it) }
                "label" -> parseCustomLabel(value)?.let { (compKey, label) ->
                    customLabels[compKey] = label
                }
            }
        }

        return LauncherPrefs(
            homeAppCount = homeAppCount,
            homeSlots = slots,
            hiddenKeys = hiddenKeys,
            customLabels = customLabels,
            alignment = alignment,
            textScale = textScale,
            boldText = boldText,
            showStatusBar = showStatusBar,
            autoShowKeyboard = autoShowKeyboard,
            autoLaunchSingleMatch = autoLaunchSingleMatch,
            themeMode = themeMode,
            swipeLeftApp = swipeLeftApp,
            swipeRightApp = swipeRightApp,
            doubleTapToLock = doubleTapToLock
        )
    }

    private fun parseBool(raw: String): Boolean? = when (raw.trim().lowercase(java.util.Locale.ROOT)) {
        "1", "true" -> true
        "0", "false" -> false
        else -> null
    }

    private fun parseSlot(value: String): HomeSlot? {
        val parts = value.split('|')
        if (parts.size !in 2..3) return null
        val index = parts[0].trim().toIntOrNull() ?: return null
        if (index !in 0 until LauncherPrefs.MAX_HOME_APP_COUNT) return null
        val key = ComponentKey.parse(parts[1]) ?: return null
        val fallback = if (parts.size == 3) {
            unescape(parts[2]).takeIf { it.isNotBlank() }
        } else {
            null
        }
        return HomeSlot(index = index, key = key, fallbackLabel = fallback)
    }

    private fun parseCustomLabel(value: String): Pair<ComponentKey, String>? {
        val pipeIdx = value.indexOf('|')
        if (pipeIdx <= 0) return null
        val key = ComponentKey.parse(value.substring(0, pipeIdx)) ?: return null
        val label = unescape(value.substring(pipeIdx + 1))
        if (label.isBlank()) return null
        return key to label
    }

    internal fun escape(input: String): String {
        if (input.isEmpty()) return input
        val sb = StringBuilder(input.length + 8)
        for (ch in input) {
            when (ch) {
                '%' -> sb.append("%25")
                '\n' -> sb.append("%0A")
                '\r' -> sb.append("%0D")
                '|' -> sb.append("%7C")
                '=' -> sb.append("%3D")
                else -> sb.append(ch)
            }
        }
        return sb.toString()
    }

    internal fun unescape(input: String): String {
        if (input.indexOf('%') < 0) return input
        val sb = StringBuilder(input.length)
        var i = 0
        while (i < input.length) {
            val ch = input[i]
            if (ch == '%' && i + 2 < input.length) {
                val decoded = decodeEscapedPair(input[i + 1], input[i + 2])
                if (decoded != null) {
                    sb.append(decoded)
                    i += 3
                    continue
                }
            }
            sb.append(ch)
            i++
        }
        return sb.toString()
    }

    private fun decodeEscapedPair(hi: Char, lo: Char): Char? {
        val code = (hi.uppercaseChar().toString() + lo.uppercaseChar().toString())
        return when (code) {
            "25" -> '%'
            "0A" -> '\n'
            "0D" -> '\r'
            "7C" -> '|'
            "3D" -> '='
            else -> null
        }
    }
}
