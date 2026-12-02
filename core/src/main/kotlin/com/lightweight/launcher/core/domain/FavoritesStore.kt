package com.lightweight.launcher.core.domain

import com.lightweight.launcher.core.model.AppEntry
import com.lightweight.launcher.core.model.ComponentKey
import com.lightweight.launcher.core.model.HomeSlot
import com.lightweight.launcher.core.model.LauncherPrefs

object FavoritesStore {

    const val MIN_HOME_APP_COUNT = LauncherPrefs.MIN_HOME_APP_COUNT
    const val MAX_HOME_APP_COUNT = LauncherPrefs.MAX_HOME_APP_COUNT

    fun setHomeAppCount(prefs: LauncherPrefs, count: Int): LauncherPrefs {
        val clampedCount = count.coerceIn(MIN_HOME_APP_COUNT, MAX_HOME_APP_COUNT)
        val normalizedSlots = LauncherPrefs.normalizeSlots(prefs.homeSlots)
        return prefs.copy(
            homeAppCount = clampedCount,
            homeSlots = normalizedSlots
        )
    }

    fun assignSlot(prefs: LauncherPrefs, index: Int, entry: AppEntry): LauncherPrefs {
        val validCount = prefs.homeAppCount.coerceIn(MIN_HOME_APP_COUNT, MAX_HOME_APP_COUNT)
        if (index !in 0 until validCount) return prefs
        val updatedSlots = LauncherPrefs.normalizeSlots(prefs.homeSlots).map { slot ->
            if (slot.index == index) {
                HomeSlot(
                    index = index,
                    key = entry.key,
                    fallbackLabel = entry.displayLabel
                )
            } else {
                slot
            }
        }
        return prefs.copy(
            homeAppCount = validCount,
            homeSlots = updatedSlots
        )
    }

    fun clearSlot(prefs: LauncherPrefs, index: Int): LauncherPrefs {
        val validCount = prefs.homeAppCount.coerceIn(MIN_HOME_APP_COUNT, MAX_HOME_APP_COUNT)
        if (index !in 0 until validCount) return prefs
        val updatedSlots = LauncherPrefs.normalizeSlots(prefs.homeSlots).map { slot ->
            if (slot.index == index) {
                HomeSlot(index = index, key = null, fallbackLabel = null)
            } else {
                slot
            }
        }
        return prefs.copy(
            homeAppCount = validCount,
            homeSlots = updatedSlots
        )
    }

    fun renameApp(prefs: LauncherPrefs, key: ComponentKey, newName: String?): LauncherPrefs {
        val trimmed = newName?.trim()?.takeIf { it.isNotEmpty() }
        val updatedLabels = if (trimmed == null) {
            prefs.customLabels - key
        } else {
            prefs.customLabels + (key to trimmed)
        }
        val updatedSlots = prefs.homeSlots.map { slot ->
            if (slot.key == key) slot.copy(fallbackLabel = trimmed) else slot
        }
        return prefs.copy(
            customLabels = updatedLabels,
            homeSlots = updatedSlots
        )
    }

    fun setHidden(prefs: LauncherPrefs, key: ComponentKey, hidden: Boolean): LauncherPrefs {
        val updatedHidden = if (hidden) prefs.hiddenKeys + key else prefs.hiddenKeys - key
        return prefs.copy(hiddenKeys = updatedHidden)
    }

    fun pruneMissingApps(prefs: LauncherPrefs, installedKeys: Set<ComponentKey>): LauncherPrefs {
        if (installedKeys.isEmpty()) return prefs
        val prunedSlots = prefs.homeSlots.map { slot ->
            if (slot.key != null && slot.key !in installedKeys) {
                HomeSlot(index = slot.index, key = null, fallbackLabel = null)
            } else {
                slot
            }
        }
        val prunedHidden = prefs.hiddenKeys.filterTo(LinkedHashSet()) { it in installedKeys }
        val prunedLabels = prefs.customLabels.filterKeys { it in installedKeys }
        val prunedLeft = prefs.swipeLeftApp?.takeIf { it in installedKeys }
        val prunedRight = prefs.swipeRightApp?.takeIf { it in installedKeys }
        return prefs.copy(
            homeSlots = prunedSlots,
            hiddenKeys = prunedHidden,
            customLabels = prunedLabels,
            swipeLeftApp = prunedLeft,
            swipeRightApp = prunedRight
        )
    }
}
