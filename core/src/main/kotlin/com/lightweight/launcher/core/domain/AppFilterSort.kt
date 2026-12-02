package com.lightweight.launcher.core.domain

import com.lightweight.launcher.core.model.AppEntry
import com.lightweight.launcher.core.model.ComponentKey
import com.lightweight.launcher.core.model.LauncherPrefs
import java.text.Normalizer
import java.util.Locale

object AppFilterSort {

    private val INVISIBLE_FORMAT_REGEX = Regex("[\\p{Cf}\\u200B\\u2060\\uFEFF\\u00AD]+")
    private val COMBINING_DIACRITICS_REGEX = Regex("\\p{InCombiningDiacriticalMarks}+")
    private val WHITESPACE_REGEX = Regex("\\s+")

    private class SortEntry(
        val entry: AppEntry,
        val normalizedKey: String,
        val loweredDisplayLabel: String
    ) : Comparable<SortEntry> {
        override fun compareTo(other: SortEntry): Int {
            var cmp = normalizedKey.compareTo(other.normalizedKey)
            if (cmp != 0) return cmp
            cmp = loweredDisplayLabel.compareTo(other.loweredDisplayLabel)
            if (cmp != 0) return cmp
            cmp = entry.key.packageName.compareTo(other.entry.key.packageName)
            if (cmp != 0) return cmp
            cmp = entry.key.className.compareTo(other.entry.key.className)
            if (cmp != 0) return cmp
            return entry.key.userSerial.compareTo(other.entry.key.userSerial)
        }
    }

    fun normalize(input: String): String {
        if (input.isEmpty()) return ""
        val withoutInvisible = INVISIBLE_FORMAT_REGEX.replace(input, "")
        if (withoutInvisible.isBlank()) return ""
        val trimmed = withoutInvisible.trim()
        val decomposed = Normalizer.normalize(trimmed, Normalizer.Form.NFKD)
        val withoutMarks = COMBINING_DIACRITICS_REGEX.replace(decomposed, "")
        val lowered = withoutMarks.lowercase(Locale.ROOT).replace('ł', 'l')
        return WHITESPACE_REGEX.replace(lowered, " ").trim()
    }

    fun sortAlphabetical(
        apps: List<AppEntry>,
        customLabels: Map<ComponentKey, String> = emptyMap()
    ): List<AppEntry> {
        if (apps.isEmpty()) return emptyList()
        val sortList = ArrayList<SortEntry>(apps.size)
        for (entry in apps) {
            val updated: AppEntry
            val norm: String
            if (customLabels.isEmpty() || !customLabels.containsKey(entry.key)) {
                updated = entry
                norm = resolveNormalizedLabel(entry)
            } else {
                val custom = customLabels[entry.key]?.trim()?.takeIf { it.isNotEmpty() }
                norm = normalize(custom ?: entry.label)
                updated = entry.copy(
                    customLabel = custom,
                    normalizedLabel = norm
                )
            }
            sortList.add(
                SortEntry(
                    entry = updated,
                    normalizedKey = norm,
                    loweredDisplayLabel = updated.displayLabel.lowercase(Locale.ROOT)
                )
            )
        }
        return finishSort(sortList)
    }

    fun visibleDrawerApps(
        apps: List<AppEntry>,
        prefs: LauncherPrefs,
        includeHidden: Boolean = false
    ): List<AppEntry> {
        if (apps.isEmpty()) return emptyList()
        val sortList = ArrayList<SortEntry>(apps.size)
        for (entry in apps) {
            val hidden = entry.key in prefs.hiddenKeys
            if (!includeHidden && hidden) continue

            val custom = prefs.customLabels[entry.key]?.trim()?.takeIf { it.isNotEmpty() }
            val norm = if (custom == null && entry.customLabel.isNullOrBlank() && isReusableNormalizedLabel(entry.normalizedLabel)) {
                entry.normalizedLabel
            } else {
                normalize(custom ?: entry.label)
            }
            val updated = if (
                entry.customLabel == custom &&
                entry.normalizedLabel == norm &&
                entry.isHidden == hidden
            ) {
                entry
            } else {
                entry.copy(
                    customLabel = custom,
                    normalizedLabel = norm,
                    isHidden = hidden
                )
            }
            sortList.add(
                SortEntry(
                    entry = updated,
                    normalizedKey = norm,
                    loweredDisplayLabel = updated.displayLabel.lowercase(Locale.ROOT)
                )
            )
        }
        return finishSort(sortList)
    }

    fun filterApps(apps: List<AppEntry>, query: String): List<AppEntry> {
        val normalizedQuery = normalize(query)
        if (normalizedQuery.isEmpty()) return apps

        val prefixMatches = ArrayList<AppEntry>()
        val substringMatches = ArrayList<AppEntry>()
        for (entry in apps) {
            val target = resolveNormalizedLabel(entry)
            if (target.startsWith(normalizedQuery)) {
                prefixMatches.add(entry)
            } else if (target.contains(normalizedQuery)) {
                substringMatches.add(entry)
            }
        }
        if (substringMatches.isEmpty()) return prefixMatches
        if (prefixMatches.isEmpty()) return substringMatches
        return ArrayList<AppEntry>(prefixMatches.size + substringMatches.size).apply {
            addAll(prefixMatches)
            addAll(substringMatches)
        }
    }

    private fun finishSort(sortList: ArrayList<SortEntry>): List<AppEntry> {
        if (sortList.isEmpty()) return emptyList()
        if (sortList.size == 1) return listOf(sortList[0].entry)
        sortList.sort()
        val result = ArrayList<AppEntry>(sortList.size)
        for (item in sortList) {
            result.add(item.entry)
        }
        return result
    }

    private fun resolveNormalizedLabel(entry: AppEntry): String {
        if (entry.customLabel.isNullOrBlank() && isReusableNormalizedLabel(entry.normalizedLabel)) {
            return entry.normalizedLabel
        }
        return normalize(entry.displayLabel)
    }

    private fun isReusableNormalizedLabel(s: String): Boolean {
        if (s.isEmpty()) return false
        var prevSpace = true
        for (i in 0 until s.length) {
            val ch = s[i]
            if (ch == ' ') {
                if (prevSpace) return false
                prevSpace = true
            } else if (ch in 'a'..'z' || ch in '0'..'9' || (ch.code in 0x21..0x7E && ch !in 'A'..'Z')) {
                prevSpace = false
            } else {
                return false
            }
        }
        return !prevSpace
    }
}
