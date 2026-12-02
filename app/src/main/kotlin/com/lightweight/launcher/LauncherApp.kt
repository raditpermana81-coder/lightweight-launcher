package com.lightweight.launcher

import android.app.Application
import android.content.Intent
import android.content.pm.LauncherApps
import android.os.UserManager
import com.lightweight.launcher.core.discovery.AppCatalogPort
import com.lightweight.launcher.core.model.AppEntry
import com.lightweight.launcher.core.model.ComponentKey

class LauncherApp : Application() {

    val appCatalog: AppCatalogPort by lazy {
        AndroidAppCatalog(this)
    }

    val prefsStore: AndroidPrefsStore by lazy {
        AndroidPrefsStore(this)
    }

    val intentDispatcher: AndroidIntentDispatcher by lazy {
        AndroidIntentDispatcher(this)
    }
}
