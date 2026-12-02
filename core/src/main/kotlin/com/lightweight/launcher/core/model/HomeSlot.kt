package com.lightweight.launcher.core.model

data class HomeSlot(
    val index: Int,
    val key: ComponentKey?,
    val fallbackLabel: String? = null
)
