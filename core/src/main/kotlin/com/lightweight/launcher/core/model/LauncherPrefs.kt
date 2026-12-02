package com.lightweight.launcher.core.model

enum class TextAlignment {
    LEFT,
    CENTER,
    RIGHT
}

enum class ThemeMode {
    DARK_SCRIM,
    AMOLED_BLACK,
    LIGHT_SCRIM
}

class LauncherPrefs(
    homeAppCount: Int = DEFAULT_HOME_APP_COUNT,
    homeSlots: List<HomeSlot> = defaultHomeSlots(),
    hiddenKeys: Set<ComponentKey> = emptySet(),
    customLabels: Map<ComponentKey, String> = emptyMap(),
    alignment: TextAlignment = TextAlignment.LEFT,
    textScale: Float = DEFAULT_TEXT_SCALE,
    boldText: Boolean = false,
    showStatusBar: Boolean = false,
    autoShowKeyboard: Boolean = true,
    autoLaunchSingleMatch: Boolean = true,
    themeMode: ThemeMode = ThemeMode.DARK_SCRIM,
    swipeLeftApp: ComponentKey? = null,
    swipeRightApp: ComponentKey? = null,
    doubleTapToLock: Boolean = false
) {
    val homeAppCount: Int = clampHomeAppCount(homeAppCount)
    val homeSlots: List<HomeSlot> = normalizeSlots(homeSlots)
    val hiddenKeys: Set<ComponentKey> = hiddenKeys.toSet()
    val customLabels: Map<ComponentKey, String> = sanitizeCustomLabels(customLabels)
    val alignment: TextAlignment = alignment
    val textScale: Float = sanitizeTextScale(textScale)
    val boldText: Boolean = boldText
    val showStatusBar: Boolean = showStatusBar
    val autoShowKeyboard: Boolean = autoShowKeyboard
    val autoLaunchSingleMatch: Boolean = autoLaunchSingleMatch
    val themeMode: ThemeMode = themeMode
    val swipeLeftApp: ComponentKey? = swipeLeftApp
    val swipeRightApp: ComponentKey? = swipeRightApp
    val doubleTapToLock: Boolean = doubleTapToLock

    val visibleHomeSlots: List<HomeSlot>
        get() = homeSlots.take(homeAppCount)

    fun copy(
        homeAppCount: Int = this.homeAppCount,
        homeSlots: List<HomeSlot> = this.homeSlots,
        hiddenKeys: Set<ComponentKey> = this.hiddenKeys,
        customLabels: Map<ComponentKey, String> = this.customLabels,
        alignment: TextAlignment = this.alignment,
        textScale: Float = this.textScale,
        boldText: Boolean = this.boldText,
        showStatusBar: Boolean = this.showStatusBar,
        autoShowKeyboard: Boolean = this.autoShowKeyboard,
        autoLaunchSingleMatch: Boolean = this.autoLaunchSingleMatch,
        themeMode: ThemeMode = this.themeMode,
        swipeLeftApp: ComponentKey? = this.swipeLeftApp,
        swipeRightApp: ComponentKey? = this.swipeRightApp,
        doubleTapToLock: Boolean = this.doubleTapToLock
    ): LauncherPrefs = LauncherPrefs(
        homeAppCount = homeAppCount,
        homeSlots = homeSlots,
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

    override fun equals(other: Any?): Boolean {
        if (this === other) return true
        if (other !is LauncherPrefs) return false
        return homeAppCount == other.homeAppCount &&
            homeSlots == other.homeSlots &&
            hiddenKeys == other.hiddenKeys &&
            customLabels == other.customLabels &&
            alignment == other.alignment &&
            textScale == other.textScale &&
            boldText == other.boldText &&
            showStatusBar == other.showStatusBar &&
            autoShowKeyboard == other.autoShowKeyboard &&
            autoLaunchSingleMatch == other.autoLaunchSingleMatch &&
            themeMode == other.themeMode &&
            swipeLeftApp == other.swipeLeftApp &&
            swipeRightApp == other.swipeRightApp &&
            doubleTapToLock == other.doubleTapToLock
    }

    override fun hashCode(): Int {
        var result = homeAppCount
        result = 31 * result + homeSlots.hashCode()
        result = 31 * result + hiddenKeys.hashCode()
        result = 31 * result + customLabels.hashCode()
        result = 31 * result + alignment.hashCode()
        result = 31 * result + textScale.hashCode()
        result = 31 * result + boldText.hashCode()
        result = 31 * result + showStatusBar.hashCode()
        result = 31 * result + autoShowKeyboard.hashCode()
        result = 31 * result + autoLaunchSingleMatch.hashCode()
        result = 31 * result + themeMode.hashCode()
        result = 31 * result + (swipeLeftApp?.hashCode() ?: 0)
        result = 31 * result + (swipeRightApp?.hashCode() ?: 0)
        result = 31 * result + doubleTapToLock.hashCode()
        return result
    }

    override fun toString(): String =
        "LauncherPrefs(homeAppCount=$homeAppCount, homeSlots=$homeSlots, " +
            "hiddenKeys=$hiddenKeys, customLabels=$customLabels, alignment=$alignment, " +
            "textScale=$textScale, boldText=$boldText, showStatusBar=$showStatusBar, " +
            "autoShowKeyboard=$autoShowKeyboard, autoLaunchSingleMatch=$autoLaunchSingleMatch, " +
            "themeMode=$themeMode, swipeLeftApp=$swipeLeftApp, swipeRightApp=$swipeRightApp)"

    companion object {
        const val MIN_HOME_APP_COUNT = 4
        const val MAX_HOME_APP_COUNT = 8
        const val DEFAULT_HOME_APP_COUNT = 6

        const val MIN_TEXT_SCALE = 0.85f
        const val MAX_TEXT_SCALE = 1.4f
        const val DEFAULT_TEXT_SCALE = 1.0f

        fun clampHomeAppCount(count: Int): Int =
            count.coerceIn(MIN_HOME_APP_COUNT, MAX_HOME_APP_COUNT)

        fun sanitizeTextScale(scale: Float): Float =
            if (!scale.isFinite()) DEFAULT_TEXT_SCALE
            else scale.coerceIn(MIN_TEXT_SCALE, MAX_TEXT_SCALE)

        fun defaultHomeSlots(): List<HomeSlot> =
            List(MAX_HOME_APP_COUNT) { index -> HomeSlot(index = index, key = null, fallbackLabel = null) }

        fun normalizeSlots(slots: List<HomeSlot>): List<HomeSlot> {
            val normalized = Array(MAX_HOME_APP_COUNT) { index ->
                HomeSlot(index = index, key = null, fallbackLabel = null)
            }
            for (slot in slots) {
                if (slot.index !in 0 until MAX_HOME_APP_COUNT) continue
                val cleanLabel = if (slot.key == null) {
                    null
                } else {
                    slot.fallbackLabel?.takeIf { it.isNotBlank() }
                }
                normalized[slot.index] = HomeSlot(
                    index = slot.index,
                    key = slot.key,
                    fallbackLabel = cleanLabel
                )
            }
            return normalized.toList()
        }

        private fun sanitizeCustomLabels(labels: Map<ComponentKey, String>): Map<ComponentKey, String> {
            if (labels.isEmpty()) return emptyMap()
            val cleaned = LinkedHashMap<ComponentKey, String>(labels.size)
            for ((key, value) in labels) {
                val trimmed = value.trim()
                if (trimmed.isNotEmpty()) {
                    cleaned[key] = trimmed
                }
            }
            return cleaned.toMap()
        }
    }
}
