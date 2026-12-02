package com.lightweight.launcher

import android.content.Context
import android.content.SharedPreferences
import com.lightweight.launcher.core.model.LauncherPrefs
import com.lightweight.launcher.core.storage.PrefsCodec

class AndroidPrefsStore(private val context: Context) {

    private val prefs: SharedPreferences =
        context.getSharedPreferences("launcher_prefs", Context.MODE_PRIVATE)

    fun load(): LauncherPrefs {
        val raw = prefs.getString("prefs_v1", null) ?: return LauncherPrefs()
        return PrefsCodec.decode(raw)
    }

    fun save(launcherPrefs: LauncherPrefs) {
        prefs.edit().putString("prefs_v1", PrefsCodec.encode(launcherPrefs)).apply()
    }
}
