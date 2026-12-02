package com.lightweight.launcher

import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.UserHandle
import android.os.UserManager
import android.provider.Settings
import com.lightweight.launcher.core.discovery.IntentSpec
import com.lightweight.launcher.core.model.ComponentKey

class AndroidIntentDispatcher(private val context: Context) {

    private val userManager: UserManager =
        context.getSystemService(Context.USER_SERVICE) as UserManager

    fun dispatch(spec: IntentSpec, activity: android.app.Activity) {
        when (spec) {
            is IntentSpec.LaunchApp -> launchApp(spec.key, activity)
            is IntentSpec.AppDetails -> openAppDetails(spec.key, activity)
            is IntentSpec.UninstallPackage -> uninstall(spec.packageName, activity)
            is IntentSpec.OpenClock -> startAction(android.provider.AlarmClock.ACTION_SET_ALARM, activity)
            is IntentSpec.OpenCalendar -> startUri(Uri.parse("content://com.android.calendar/time/"), activity)
            is IntentSpec.OpenWallpaperPicker -> {
                val i = Intent(Intent.ACTION_SET_WALLPAPER)
                activity.startActivity(Intent.createChooser(i, "Choose Wallpaper"))
            }
            is IntentSpec.OpenHomeSettings -> {
                val i = Intent(Settings.ACTION_HOME_SETTINGS)
                activity.startActivity(i)
            }
            is IntentSpec.ExpandNotificationShade -> {
                // Sending broadcast to expand status bar (requires STATUS_BAR permission - silently fails without)
                try {
                    @Suppress("DEPRECATION")
                    val sbService = context.getSystemService("statusbar")
                    val sbClass = Class.forName("android.app.StatusBarManager")
                    sbClass.getMethod("expandNotificationsPanel").invoke(sbService)
                } catch (_: Exception) {}
            }
        }
    }

    private fun launchApp(key: ComponentKey, activity: android.app.Activity) {
        val userHandle = userForSerial(key.userSerial) ?: return
        val cn = ComponentName(key.packageName, key.className)
        if (key.userSerial != 0L) {
            try {
                val launcherApps = context.getSystemService(Context.LAUNCHER_APPS_SERVICE) as? android.content.pm.LauncherApps
                if (launcherApps != null) {
                    launcherApps.startMainActivity(cn, userHandle, null, null)
                    return
                }
            } catch (_: Exception) {}
        }
        val intent = Intent(Intent.ACTION_MAIN).apply {
            addCategory(Intent.CATEGORY_LAUNCHER)
            component = cn
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED
        }
        try {
            activity.startActivity(intent)
        } catch (_: Exception) {}
    }

    private fun openAppDetails(key: ComponentKey, activity: android.app.Activity) {
        val intent = Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS).apply {
            data = Uri.fromParts("package", key.packageName, null)
            flags = Intent.FLAG_ACTIVITY_NEW_TASK
        }
        try { activity.startActivity(intent) } catch (_: Exception) {}
    }

    private fun uninstall(packageName: String, activity: android.app.Activity) {
        val intent = Intent(Intent.ACTION_UNINSTALL_PACKAGE).apply {
            data = Uri.fromParts("package", packageName, null)
        }
        try { activity.startActivity(intent) } catch (_: Exception) {}
    }

    private fun startAction(action: String, activity: android.app.Activity) {
        try { activity.startActivity(Intent(action)) } catch (_: Exception) {}
    }

    private fun startUri(uri: Uri, activity: android.app.Activity) {
        try { activity.startActivity(Intent(Intent.ACTION_VIEW, uri)) } catch (_: Exception) {}
    }

    private fun userForSerial(serial: Long): UserHandle? {
        return userManager.getUserForSerialNumber(serial)
    }
}
