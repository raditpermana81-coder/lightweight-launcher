package com.lightweight.launcher

import android.content.Context
import android.content.Intent
import android.content.pm.LauncherApps
import android.content.pm.PackageManager
import android.os.UserHandle
import android.os.UserManager
import com.lightweight.launcher.core.discovery.AppCatalogPort
import com.lightweight.launcher.core.model.AppEntry
import com.lightweight.launcher.core.model.ComponentKey

class AndroidAppCatalog(private val context: Context) : AppCatalogPort {

    private val launcherApps: LauncherApps =
        context.getSystemService(Context.LAUNCHER_APPS_SERVICE) as LauncherApps

    private val userManager: UserManager =
        context.getSystemService(Context.USER_SERVICE) as UserManager

    private val packageManager: PackageManager = context.packageManager

    override fun loadLaunchableApps(): List<AppEntry> {
        val result = mutableListOf<AppEntry>()
        val seenKeys = mutableSetOf<String>()

        // 1. Ambil dari LauncherApps (mendukung multi-user / work profile)
        try {
            val profiles: List<UserHandle> = launcherApps.profiles
            for (profile in profiles) {
                val serial = userManager.getSerialNumberForUser(profile)
                val activities = launcherApps.getActivityList(null, profile)
                for (info in activities) {
                    val pkg = info.componentName.packageName
                    val cls = info.componentName.className
                    val id = "$pkg/$cls/$serial"
                    if (seenKeys.add(id)) {
                        val label = info.label?.toString()?.trim() ?: cls
                        result.add(
                            AppEntry(
                                key = ComponentKey(pkg, cls, serial),
                                label = label,
                                normalizedLabel = label.lowercase(),
                                isSystemApp = false
                            )
                        )
                    }
                }
            }
        } catch (_: Exception) {}

        // 2. Fallback via PackageManager queryIntentActivities hanya jika LauncherApps kosong
        if (result.isEmpty()) {
            try {
                val mainIntent = Intent(Intent.ACTION_MAIN, null).apply {
                    addCategory(Intent.CATEGORY_LAUNCHER)
                }
                val resolved = packageManager.queryIntentActivities(mainIntent, 0)
                for (ri in resolved) {
                    val ai = ri.activityInfo ?: continue
                    val pkg = ai.packageName
                    val cls = ai.name
                    val id = "$pkg/$cls/0"
                    if (seenKeys.add(id)) {
                        val label = ri.loadLabel(packageManager)?.toString()?.trim() ?: cls
                        result.add(
                            AppEntry(
                                key = ComponentKey(pkg, cls, 0L),
                                label = label,
                                normalizedLabel = label.lowercase(),
                                isSystemApp = false
                            )
                        )
                    }
                }
            } catch (_: Exception) {}
        }

        return result
    }
}
