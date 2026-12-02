package com.lightweight.launcher.core.model

data class AppEntry(
    val key: ComponentKey,
    val label: String,
    val normalizedLabel: String,
    val isSystemApp: Boolean,
    val customLabel: String? = null,
    val isHidden: Boolean = false
) {
    val displayLabel: String
        get() = customLabel?.takeIf { it.isNotBlank() } ?: label
}
