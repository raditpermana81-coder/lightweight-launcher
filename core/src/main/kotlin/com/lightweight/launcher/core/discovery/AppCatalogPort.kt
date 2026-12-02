package com.lightweight.launcher.core.discovery

import com.lightweight.launcher.core.model.AppEntry

interface AppCatalogPort {
    fun loadLaunchableApps(): List<AppEntry>
}
