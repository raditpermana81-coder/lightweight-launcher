package com.lightweight.launcher.ui

import android.app.Activity
import android.app.AlertDialog
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.LauncherApps
import android.graphics.Color
import android.os.BatteryManager
import android.os.Build
import android.os.Bundle
import android.os.UserHandle
import android.text.Editable
import android.text.TextWatcher
import android.view.Gravity
import android.view.HapticFeedbackConstants
import android.view.MotionEvent
import android.view.View
import android.view.ViewGroup
import android.view.WindowManager
import android.view.inputmethod.EditorInfo
import android.view.inputmethod.InputMethodManager
import android.widget.EditText
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.TextView
import android.widget.Toast
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.lightweight.launcher.AndroidAppCatalog
import com.lightweight.launcher.AndroidIntentDispatcher
import com.lightweight.launcher.AndroidPrefsStore
import com.lightweight.launcher.LauncherApp
import com.lightweight.launcher.core.discovery.IntentSpec
import com.lightweight.launcher.core.domain.AppFilterSort
import com.lightweight.launcher.core.model.AppEntry
import com.lightweight.launcher.core.model.ComponentKey
import com.lightweight.launcher.core.model.HomeSlot
import com.lightweight.launcher.core.model.LauncherPrefs
import com.lightweight.launcher.core.model.TextAlignment
import com.lightweight.launcher.core.model.ThemeMode
import java.util.concurrent.Executors
import kotlin.math.abs

class MainActivity : Activity() {

    private lateinit var catalog: AndroidAppCatalog
    private lateinit var prefsStore: AndroidPrefsStore
    private lateinit var dispatcher: AndroidIntentDispatcher

    private lateinit var prefs: LauncherPrefs
    private var allApps: List<AppEntry> = emptyList()

    private val bgExecutor = Executors.newSingleThreadExecutor()

    private lateinit var rootLayout: FrameLayout
    private lateinit var homeView: LinearLayout
    private lateinit var homeAppsContainer: LinearLayout
    private lateinit var drawerView: LinearLayout
    private lateinit var searchBox: EditText
    private lateinit var clearBtn: TextView
    private lateinit var recyclerView: RecyclerView
    private lateinit var adapter: AppListAdapter
    private lateinit var fastScrollLayout: LinearLayout

    private var showingDrawer = false

    private val batteryReceiver = object : BroadcastReceiver() {
        override fun onReceive(ctx: Context, intent: Intent) {
            updateBatteryText(intent)
        }
    }
    private var batteryTextView: TextView? = null
    private var sotTextView: TextView? = null

    private var lastAppliedTheme: ThemeMode? = null
    private var lastSotQueryTime = 0L
    private var cachedSotMillis = -1L
    private var activeSettingsDialog: AlertDialog? = null
    private var lastSettingsOpenTime = 0L

    private lateinit var clockLayout: LinearLayout
    private lateinit var clockView: android.widget.TextClock
    private lateinit var dateView: android.widget.TextClock
    private lateinit var swipeUpHint: TextView

    private var launcherApps: LauncherApps? = null
    private val launcherAppsCallback = object : LauncherApps.Callback() {
        override fun onPackageAdded(packageName: String, user: UserHandle) {
            reloadAppsAsync()
        }
        override fun onPackageRemoved(packageName: String, user: UserHandle) {
            reloadAppsAsync()
        }
        override fun onPackageChanged(packageName: String, user: UserHandle) {
            reloadAppsAsync()
        }
        override fun onPackagesAvailable(packageNames: Array<out String>?, user: UserHandle?, replacing: Boolean) {
            reloadAppsAsync()
        }
        override fun onPackagesUnavailable(packageNames: Array<out String>?, user: UserHandle?, replacing: Boolean) {
            reloadAppsAsync()
        }
    }

    private val pkgReceiver = object : BroadcastReceiver() {
        override fun onReceive(ctx: Context, intent: Intent) {
            reloadAppsAsync()
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val app = application as LauncherApp
        catalog = app.appCatalog as AndroidAppCatalog
        prefsStore = app.prefsStore
        dispatcher = app.intentDispatcher

        prefs = prefsStore.load()

        setupWindow()
        buildUI()
        showHome()

        launcherApps = getSystemService(Context.LAUNCHER_APPS_SERVICE) as? LauncherApps
        try {
            launcherApps?.registerCallback(launcherAppsCallback)
        } catch (_: Exception) {}

        // Asynchronous app discovery to decouple from Main Thread
        reloadAppsAsync()
    }

    override fun onResume() {
        super.onResume()
        applyTheme()
        if (showingDrawer) {
            val query = searchBox.text?.toString()?.trim() ?: ""
            adapter.submitList(AppFilterSort.filterApps(allApps, query))
        } else {
            showHome()
        }
        try { unregisterReceiver(batteryReceiver) } catch (_: Exception) {}
        try {
            registerReceiver(batteryReceiver, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
        } catch (_: Exception) {}
        updateSotDisplay()
        // Always refresh app catalog on resume to detect apps installed via ADB or in background
        reloadAppsAsync()
    }

    override fun onNewIntent(intent: Intent?) {
        super.onNewIntent(intent)
        resetToHome()
    }

    override fun onPause() {
        super.onPause()
        activeSettingsDialog?.dismiss()
        activeSettingsDialog = null
        try { unregisterReceiver(batteryReceiver) } catch (_: Exception) {}
    }

    override fun onStart() {
        super.onStart()
        val filter = IntentFilter().apply {
            addAction(Intent.ACTION_PACKAGE_ADDED)
            addAction(Intent.ACTION_PACKAGE_REMOVED)
            addAction(Intent.ACTION_PACKAGE_CHANGED)
            addDataScheme("package")
        }
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                registerReceiver(pkgReceiver, filter, Context.RECEIVER_EXPORTED)
            } else {
                registerReceiver(pkgReceiver, filter)
            }
        } catch (_: Exception) {}
    }

    override fun onStop() {
        super.onStop()
        try { unregisterReceiver(pkgReceiver) } catch (_: Exception) {}
    }

    override fun onDestroy() {
        super.onDestroy()
        try {
            launcherApps?.unregisterCallback(launcherAppsCallback)
        } catch (_: Exception) {}
        try { unregisterReceiver(pkgReceiver) } catch (_: Exception) {}
        try { unregisterReceiver(batteryReceiver) } catch (_: Exception) {}
        bgExecutor.shutdownNow()
    }

    @Deprecated("Deprecated in Java")
    override fun onBackPressed() {
        if (showingDrawer) {
            hideKeyboard()
            showHome()
        }
    }

    private fun setupWindow() {
        window.setBackgroundDrawable(null)
        window.setFlags(
            WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
        )
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            @Suppress("DEPRECATION")
            window.setDecorFitsSystemWindows(false)
        } else {
            @Suppress("DEPRECATION")
            window.decorView.systemUiVisibility =
                View.SYSTEM_UI_FLAG_LAYOUT_STABLE or View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
        }
        @Suppress("DEPRECATION")
        window.statusBarColor = Color.TRANSPARENT
        @Suppress("DEPRECATION")
        window.navigationBarColor = Color.TRANSPARENT
    }

    private fun isDark(): Boolean {
        return when (prefs.themeMode) {
            ThemeMode.DARK_SCRIM, ThemeMode.AMOLED_BLACK -> true
            ThemeMode.LIGHT_SCRIM -> false
        }
    }

    private fun bg(): Int = when (prefs.themeMode) {
        ThemeMode.AMOLED_BLACK -> Color.parseColor("#000000")
        ThemeMode.DARK_SCRIM -> Color.parseColor("#B30A0A0A")
        ThemeMode.LIGHT_SCRIM -> Color.parseColor("#B3F5F5F3")
    }

    private fun fg() = if (isDark()) Color.parseColor("#F0F0F0") else Color.parseColor("#151515")
    private fun fgMuted() = if (isDark()) Color.parseColor("#808080") else Color.parseColor("#757575")
    private fun surfaceBg() = if (isDark()) Color.parseColor("#331E1E1E") else Color.parseColor("#44E0E0DC")

    private fun haptic(view: View) {
        view.performHapticFeedback(HapticFeedbackConstants.LONG_PRESS)
    }

    private fun buildUI() {
        rootLayout = FrameLayout(this).apply {
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT
            )
        }

        // ---- HOME VIEW ----
        homeView = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT
            )
            setPadding(dpToPx(28), dpToPx(60), dpToPx(28), dpToPx(48))
            setOnLongClickListener {
                haptic(it)
                showSettingsDialog()
                true
            }
        }

        // ---- DRAWER VIEW ----
        drawerView = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT
            )
            setPadding(dpToPx(20), dpToPx(56), dpToPx(8), dpToPx(16))
            setOnClickListener { hideKeyboard() }
        }

        val searchRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).also { it.bottomMargin = dpToPx(12); it.rightMargin = dpToPx(12) }
        }

        val searchBoxContainer = FrameLayout(this).apply {
            layoutParams = LinearLayout.LayoutParams(
                0,
                LinearLayout.LayoutParams.WRAP_CONTENT,
                1.0f
            )
        }

        searchBox = EditText(this).apply {
            hint = "Search apps"
            setSingleLine(true)
            imeOptions = EditorInfo.IME_ACTION_GO
            inputType = android.text.InputType.TYPE_CLASS_TEXT
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.WRAP_CONTENT
            )
            setPadding(dpToPx(14), dpToPx(10), dpToPx(38), dpToPx(10))
            textSize = 15f
            addTextChangedListener(object : TextWatcher {
                override fun beforeTextChanged(s: CharSequence?, start: Int, count: Int, after: Int) {}
                override fun onTextChanged(s: CharSequence?, start: Int, before: Int, count: Int) {
                    val q = s?.toString()?.trim() ?: ""
                    clearBtn.visibility = if (q.isNotEmpty()) View.VISIBLE else View.GONE
                    val filtered = AppFilterSort.filterApps(allApps, q)
                    adapter.submitList(filtered)
                    if (q.isNotEmpty() && filtered.size == 1 && prefs.autoLaunchSingleMatch) {
                        launchApp(filtered[0])
                    }
                }
                override fun afterTextChanged(s: Editable?) {}
            })
            setOnEditorActionListener { _, actionId, _ ->
                if (actionId == EditorInfo.IME_ACTION_GO) {
                    val query = text.toString()
                    val filtered = AppFilterSort.filterApps(allApps, query)
                    if (filtered.isNotEmpty()) launchApp(filtered[0])
                    true
                } else false
            }
        }

        clearBtn = TextView(this).apply {
            text = "✖"
            textSize = 14f
            setTextColor(fgMuted())
            visibility = View.GONE
            setPadding(dpToPx(10), dpToPx(8), dpToPx(12), dpToPx(8))
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.WRAP_CONTENT,
                FrameLayout.LayoutParams.WRAP_CONTENT,
                Gravity.END or Gravity.CENTER_VERTICAL
            )
            setOnClickListener {
                haptic(it)
                searchBox.text?.clear()
            }
        }

        searchBoxContainer.addView(searchBox)
        searchBoxContainer.addView(clearBtn)

        val settingsBtn = TextView(this).apply {
            text = "⚙"
            textSize = 22f
            setPadding(dpToPx(12), dpToPx(8), dpToPx(8), dpToPx(8))
            setOnClickListener {
                haptic(it)
                showSettingsDialog()
            }
        }

        searchRow.addView(searchBoxContainer)
        searchRow.addView(settingsBtn)

        val drawerBody = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                0,
                1.0f
            )
        }

        // 120Hz Hardware Accelerated RecyclerView
        recyclerView = RecyclerView(this).apply {
            layoutManager = LinearLayoutManager(this@MainActivity)
            setHasFixedSize(true)
            itemAnimator = null // Zero unnecessary animator overhead
            layoutParams = LinearLayout.LayoutParams(
                0,
                LinearLayout.LayoutParams.MATCH_PARENT,
                1.0f
            )
            setOnTouchListener { _, event ->
                if (event.action == MotionEvent.ACTION_DOWN) {
                    hideKeyboard()
                }
                false
            }
        }

        adapter = AppListAdapter(
            onAppClick = { launchApp(it) },
            onAppLongClick = { showAppActionDialog(it) },
            getGravity = {
                when (prefs.alignment) {
                    TextAlignment.LEFT -> Gravity.START
                    TextAlignment.RIGHT -> Gravity.END
                    TextAlignment.CENTER -> Gravity.CENTER_HORIZONTAL
                }
            },
            getTextScale = { prefs.textScale },
            isBold = { prefs.boldText },
            getFgColor = { fg() },
            getAccentColor = { accent() },
            dpToPx = { dpToPx(it) }
        )
        recyclerView.adapter = adapter

        // Fast Scrollbar A-Z
        fastScrollLayout = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER_HORIZONTAL
            layoutParams = LinearLayout.LayoutParams(
                dpToPx(24),
                LinearLayout.LayoutParams.MATCH_PARENT
            )
        }
        buildFastScrollLetters()

        drawerBody.addView(recyclerView)
        drawerBody.addView(fastScrollLayout)

        drawerView.addView(searchRow)
        drawerView.addView(drawerBody)

        // Build Home structure once
        buildClockAndBatteryWidget()
        homeAppsContainer = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            )
        }
        homeView.addView(homeAppsContainer)
        buildSwipeUpHint()

        drawerView.visibility = View.GONE
        homeView.visibility = View.VISIBLE
        rootLayout.addView(homeView)
        rootLayout.addView(drawerView)
        setContentView(rootLayout)
        applyTheme()
    }

    private fun applyTheme() {
        val currentBg = bg()
        rootLayout.setBackgroundColor(currentBg)
        searchBox.setTextColor(fg())
        searchBox.setHintTextColor(fgMuted())
        searchBox.setBackgroundColor(surfaceBg())
        drawerView.setBackgroundColor(Color.TRANSPARENT)
        homeView.setBackgroundColor(Color.TRANSPARENT)
        if (::clockView.isInitialized) {
            refreshClockAndWidgetStyling()
        }
    }

    private fun refreshClockAndWidgetStyling() {
        val clockGravity = when (prefs.alignment) {
            TextAlignment.LEFT -> Gravity.START
            TextAlignment.RIGHT -> Gravity.END
            TextAlignment.CENTER -> Gravity.CENTER_HORIZONTAL
        }
        clockLayout.gravity = clockGravity
        clockView.textSize = 56f * prefs.textScale
        clockView.setTextColor(fg())
        dateView.textSize = 15f * prefs.textScale
        dateView.setTextColor(fgMuted())
        batteryTextView?.textSize = 12f * prefs.textScale
        batteryTextView?.setTextColor(fgMuted())
        sotTextView?.textSize = 12f * prefs.textScale
        sotTextView?.setTextColor(fgMuted())
    }

    private fun showHome() {
        showingDrawer = false
        drawerView.visibility = View.GONE
        homeView.visibility = View.VISIBLE
        buildHomeApps()
    }

    private fun buildClockAndBatteryWidget() {
        val clockGravity = when (prefs.alignment) {
            TextAlignment.LEFT -> Gravity.START
            TextAlignment.RIGHT -> Gravity.END
            TextAlignment.CENTER -> Gravity.CENTER_HORIZONTAL
        }

        clockLayout = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = clockGravity
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).also {
                it.bottomMargin = dpToPx(24)
            }
            setOnLongClickListener {
                haptic(it)
                showSettingsDialog()
                true
            }
        }

        clockView = android.widget.TextClock(this).apply {
            format24Hour = "HH:mm"
            format12Hour = "hh:mm"
            textSize = 56f * prefs.textScale
            setTextColor(fg())
            setTypeface(null, android.graphics.Typeface.BOLD)
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            )
            setOnClickListener {
                haptic(it)
                dispatcher.dispatch(IntentSpec.OpenClock, this@MainActivity)
            }
            setOnLongClickListener {
                haptic(it)
                showSettingsDialog()
                true
            }
        }

        dateView = android.widget.TextClock(this).apply {
            format24Hour = "EEEE, d MMMM"
            format12Hour = "EEEE, MMMM d"
            textSize = 15f * prefs.textScale
            setTextColor(fgMuted())
            setPadding(dpToPx(2), 0, 0, 0)
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            )
            setOnClickListener {
                haptic(it)
                dispatcher.dispatch(IntentSpec.OpenCalendar, this@MainActivity)
            }
            setOnLongClickListener {
                haptic(it)
                showSettingsDialog()
                true
            }
        }

        batteryTextView = TextView(this).apply {
            text = "•••%"
            textSize = 12f * prefs.textScale
            setTextColor(fgMuted())
            setPadding(dpToPx(2), dpToPx(4), 0, 0)
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            )
        }

        sotTextView = TextView(this).apply {
            text = "• SOT: --"
            textSize = 12f * prefs.textScale
            setTextColor(fgMuted())
            setPadding(dpToPx(8), dpToPx(4), 0, 0)
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            )
            setOnClickListener {
                haptic(it)
                requestUsageStatsPermissionIfNeeded()
            }
        }

        val infoRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            )
        }
        infoRow.addView(batteryTextView)
        infoRow.addView(sotTextView)
        try {
            val stickyBattery = registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
            updateBatteryText(stickyBattery)
        } catch (_: Exception) {}

        clockLayout.addView(clockView)
        clockLayout.addView(dateView)
        clockLayout.addView(infoRow)
        homeView.addView(clockLayout)

        val spacer = View(this).apply {
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                0,
                1.0f
            )
        }
        homeView.addView(spacer)
    }

    private fun updateBatteryText(intent: Intent?) {
        if (intent == null || batteryTextView == null) return
        val level = intent.getIntExtra(BatteryManager.EXTRA_LEVEL, -1)
        val scale = intent.getIntExtra(BatteryManager.EXTRA_SCALE, -1)
        val status = intent.getIntExtra(BatteryManager.EXTRA_STATUS, -1)
        val isCharging = status == BatteryManager.BATTERY_STATUS_CHARGING ||
                status == BatteryManager.BATTERY_STATUS_FULL
        if (level >= 0 && scale > 0) {
            val pct = (level * 100) / scale
            val chargingTag = if (isCharging) " ⚡" else ""
            batteryTextView?.text = "$pct%$chargingTag"
        }
    }

    private fun updateSotDisplay() {
        val sotTv = sotTextView ?: return
        val now = System.currentTimeMillis()
        if (cachedSotMillis >= 0 && (now - lastSotQueryTime < 30_000L)) {
            val hours = cachedSotMillis / (1000 * 60 * 60)
            val minutes = (cachedSotMillis / (1000 * 60)) % 60
            sotTv.text = if (hours > 0) "• SOT ${hours}h ${minutes}m" else "• SOT ${minutes}m"
            return
        }
        bgExecutor.execute {
            val totalMillis = calculateTodayScreenTime()
            cachedSotMillis = totalMillis
            lastSotQueryTime = System.currentTimeMillis()
            runOnUiThread {
                if (totalMillis >= 0) {
                    val hours = totalMillis / (1000 * 60 * 60)
                    val minutes = (totalMillis / (1000 * 60)) % 60
                    sotTv.text = if (hours > 0) "• SOT ${hours}h ${minutes}m" else "• SOT ${minutes}m"
                } else {
                    sotTv.text = "• SOT: izin"
                }
            }
        }
    }

    private fun calculateTodayScreenTime(): Long {
        val usageStatsManager = getSystemService(Context.USAGE_STATS_SERVICE) as? android.app.usage.UsageStatsManager
            ?: return -1L

        val calendar = java.util.Calendar.getInstance().apply {
            set(java.util.Calendar.HOUR_OF_DAY, 0)
            set(java.util.Calendar.MINUTE, 0)
            set(java.util.Calendar.SECOND, 0)
            set(java.util.Calendar.MILLISECOND, 0)
        }
        val startTime = calendar.timeInMillis
        val endTime = System.currentTimeMillis()

        val stats = usageStatsManager.queryUsageStats(
            android.app.usage.UsageStatsManager.INTERVAL_DAILY,
            startTime,
            endTime
        )
        if (stats.isNullOrEmpty()) return -1L

        var totalTimeForeground = 0L
        for (usage in stats) {
            totalTimeForeground += usage.totalTimeInForeground
        }
        return totalTimeForeground
    }

    private fun requestUsageStatsPermissionIfNeeded() {
        if (calculateTodayScreenTime() < 0) {
            AlertDialog.Builder(this)
                .setTitle("Izin Akses Penggunaan (SOT)")
                .setMessage("Agar widget SOT (Screen On Time) hari ini dapat dihitung, aktifkan izin Akses Penggunaan untuk Lightweight Launcher.")
                .setPositiveButton("Buka Pengaturan") { _, _ ->
                    startActivity(Intent(android.provider.Settings.ACTION_USAGE_ACCESS_SETTINGS))
                }
                .setNegativeButton("Batal", null)
                .show()
        }
    }

    private fun buildHomeApps() {
        if (!::homeAppsContainer.isInitialized) return
        homeAppsContainer.removeAllViews()
        val count = prefs.homeAppCount
        val slots = prefs.homeSlots.toMutableList()

        for (i in 0 until count) {
            val slot = slots.firstOrNull { it.index == i }
            val key = slot?.key

            var targetApp = if (key != null) allApps.firstOrNull { it.key == key } else null

            if (targetApp == null && i < allApps.size) {
                targetApp = allApps[i]
            }

            if (targetApp != null) {
                homeAppsContainer.addView(makeHomeTextLabel(targetApp.displayLabel, i) {
                    launchApp(targetApp)
                })
            }
        }
    }

    private fun makeHomeTextLabel(text: String, slotIndex: Int, onClick: () -> Unit): TextView {
        val gravity = when (prefs.alignment) {
            TextAlignment.LEFT -> Gravity.START
            TextAlignment.RIGHT -> Gravity.END
            TextAlignment.CENTER -> Gravity.CENTER_HORIZONTAL
        }
        return TextView(this).apply {
            this.text = text
            this.gravity = gravity
            textSize = 20f * prefs.textScale
            setTextColor(fg())
            if (prefs.boldText) setTypeface(null, android.graphics.Typeface.BOLD)
            setPadding(0, dpToPx(8), 0, dpToPx(8))
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            )
            setOnClickListener {
                haptic(it)
                onClick()
            }
            setOnLongClickListener {
                haptic(it)
                showPickHomeAppDialog(slotIndex)
                true
            }
        }
    }

    // Touch handling for gestures (Swipe up = Drawer, Swipe down = Notification shade, Swipe left/right = App shortcuts)
    private var touchStartY = 0f
    private var touchStartX = 0f
    private var isDragging = false

    override fun dispatchTouchEvent(ev: MotionEvent): Boolean {
        if (!showingDrawer) {
            when (ev.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    touchStartY = ev.rawY
                    touchStartX = ev.rawX
                    isDragging = false
                }
                MotionEvent.ACTION_MOVE -> {
                    val dy = ev.rawY - touchStartY
                    val dx = ev.rawX - touchStartX
                    val slop = android.view.ViewConfiguration.get(this).scaledTouchSlop
                    if (!isDragging && (abs(dy) > slop || abs(dx) > slop)) {
                        isDragging = true
                        homeView.cancelLongPress()
                        rootLayout.cancelLongPress()
                        val cancelEvent = MotionEvent.obtain(ev).apply {
                            action = MotionEvent.ACTION_CANCEL
                        }
                        super.dispatchTouchEvent(cancelEvent)
                        cancelEvent.recycle()
                        return true
                    }
                    if (isDragging) {
                        return true
                    }
                }
                MotionEvent.ACTION_UP -> {
                    if (isDragging) {
                        isDragging = false
                        val dy = ev.rawY - touchStartY
                        val dx = ev.rawX - touchStartX
                        val absDy = abs(dy)
                        val absDx = abs(dx)
                        val thresholdPx = 36 * resources.displayMetrics.density

                        if (absDy > thresholdPx && absDy > absDx) {
                            if (dy < 0) {
                                haptic(rootLayout)
                                showDrawer()
                                return true
                            } else {
                                haptic(rootLayout)
                                dispatcher.dispatch(IntentSpec.ExpandNotificationShade, this)
                                return true
                            }
                        } else if (absDx > thresholdPx && absDx > absDy) {
                            if (dx < 0) {
                                haptic(rootLayout)
                                handleSwipeApp(prefs.swipeLeftApp, "Kamera / App Kiri") {
                                    showPickGestureAppDialog(isLeft = true)
                                }
                                return true
                            } else {
                                haptic(rootLayout)
                                handleSwipeApp(prefs.swipeRightApp, "Telepon / App Kanan") {
                                    showPickGestureAppDialog(isLeft = false)
                                }
                                return true
                            }
                        }
                        return true
                    }
                }
                MotionEvent.ACTION_CANCEL -> {
                    isDragging = false
                }
            }
        } else {
            when (ev.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    touchStartY = ev.rawY
                    touchStartX = ev.rawX
                }
                MotionEvent.ACTION_UP -> {
                    val dy = ev.rawY - touchStartY
                    val dx = ev.rawX - touchStartX
                    val absDy = abs(dy)
                    val absDx = abs(dx)
                    val thresholdPx = 50 * resources.displayMetrics.density
                    if (dy > thresholdPx && absDy > absDx && touchStartY < resources.displayMetrics.heightPixels * 0.45f) {
                        val firstVisible = (recyclerView.layoutManager as? LinearLayoutManager)?.findFirstCompletelyVisibleItemPosition() ?: 0
                        if (firstVisible <= 0) {
                            haptic(rootLayout)
                            hideKeyboard()
                            showHome()
                            return true
                        }
                    }
                }
            }
        }
        return super.dispatchTouchEvent(ev)
    }

    private fun handleSwipeApp(key: ComponentKey?, labelHint: String, onUnset: () -> Unit) {
        if (key != null) {
            val app = allApps.firstOrNull { it.key == key }
            if (app != null) {
                launchApp(app)
                return
            }
        }
        onUnset()
    }

    private fun showPickGestureAppDialog(isLeft: Boolean) {
        val title = if (isLeft) "Pilih App untuk Swipe Kiri (e.g. Kamera):" else "Pilih App untuk Swipe Kanan (e.g. Telepon):"
        val names = allApps.map { it.displayLabel }.toTypedArray()
        AlertDialog.Builder(this)
            .setTitle(title)
            .setItems(names) { _, which ->
                val chosen = allApps[which]
                val updated = if (isLeft) prefs.copy(swipeLeftApp = chosen.key) else prefs.copy(swipeRightApp = chosen.key)
                updatePrefs(updated)
                Toast.makeText(this, "${chosen.displayLabel} disetel untuk gesture!", Toast.LENGTH_SHORT).show()
            }
            .show()
    }

    private fun buildSwipeUpHint() {
        swipeUpHint = TextView(this).apply {
            text = "↑"
            textSize = 22f
            setTextColor(fgMuted())
            gravity = Gravity.CENTER_HORIZONTAL
            setPadding(0, dpToPx(16), 0, 0)
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            )
            setOnClickListener {
                haptic(it)
                showDrawer()
            }
        }
        homeView.addView(swipeUpHint)
    }

    private fun showDrawer() {
        showingDrawer = true
        activeSettingsDialog?.dismiss()
        activeSettingsDialog = null
        homeView.visibility = View.GONE
        drawerView.visibility = View.VISIBLE
        if (searchBox.text?.isNotEmpty() == true) {
            searchBox.text?.clear()
        } else {
            adapter.submitList(allApps)
        }
        if (prefs.autoShowKeyboard) {
            searchBox.requestFocus()
            val imm = getSystemService(Context.INPUT_METHOD_SERVICE) as InputMethodManager
            imm.showSoftInput(searchBox, InputMethodManager.SHOW_IMPLICIT)
        }
    }

    private fun buildFastScrollLetters() {
        fastScrollLayout.removeAllViews()
        val letters = ('A'..'Z').toList()
        for (ch in letters) {
            val tv = TextView(this).apply {
                text = ch.toString()
                textSize = 10f
                setTextColor(fgMuted())
                gravity = Gravity.CENTER
                setPadding(0, dpToPx(1), 0, dpToPx(1))
                setOnClickListener {
                    haptic(it)
                    val targetPos = adapter.findPositionForChar(ch)
                    if (targetPos >= 0) {
                        (recyclerView.layoutManager as LinearLayoutManager).scrollToPositionWithOffset(targetPos, 0)
                    }
                }
            }
            fastScrollLayout.addView(tv)
        }
    }

    private fun accent(): Int = if (isDark()) Color.parseColor("#4A9EFF") else Color.parseColor("#2383E2")

    private fun showAppActionDialog(app: AppEntry) {
        val options = arrayOf(
            "Pin ke Home",
            "Sembunyikan App",
            "Ganti Nama (Rename)",
            "Info Aplikasi",
            "Uninstall"
        )
        AlertDialog.Builder(this)
            .setTitle(app.displayLabel)
            .setItems(options) { _, which ->
                when (which) {
                    0 -> showPickSlotForApp(app)
                    1 -> hideApp(app)
                    2 -> showRenameDialog(app)
                    3 -> dispatcher.dispatch(IntentSpec.AppDetails(app.key), this)
                    4 -> dispatcher.dispatch(IntentSpec.UninstallPackage(app.key.packageName), this)
                }
            }
            .show()
    }

    private fun showPickSlotForApp(app: AppEntry) {
        val slotCount = prefs.homeAppCount
        val items = Array(slotCount) { "Slot ${it + 1}" }
        AlertDialog.Builder(this)
            .setTitle("Pilih Posisi Home:")
            .setItems(items) { _, which ->
                val currentSlots = prefs.homeSlots.toMutableList()
                val updatedSlots = currentSlots.map { slot ->
                    if (slot.index == which) {
                        HomeSlot(index = which, key = app.key, fallbackLabel = app.displayLabel)
                    } else if (slot.key == app.key) {
                        HomeSlot(index = slot.index, key = null, fallbackLabel = null)
                    } else if (slot.key == null && slot.index < allApps.size) {
                        HomeSlot(index = slot.index, key = allApps[slot.index].key, fallbackLabel = allApps[slot.index].displayLabel)
                    } else slot
                }
                updatePrefs(prefs.copy(homeSlots = updatedSlots))
                Toast.makeText(this, "${app.displayLabel} disematkan ke Slot ${which + 1}", Toast.LENGTH_SHORT).show()
                showHome()
            }
            .show()
    }

    private fun showPickHomeAppDialog(slotIndex: Int) {
        val names = allApps.map { it.displayLabel }.toTypedArray()
        AlertDialog.Builder(this)
            .setTitle("Pilih App untuk Slot ${slotIndex + 1}:")
            .setItems(names) { _, which ->
                val chosen = allApps[which]
                val currentSlots = prefs.homeSlots.toMutableList()
                val updatedSlots = currentSlots.map { slot ->
                    if (slot.index == slotIndex) {
                        HomeSlot(index = slotIndex, key = chosen.key, fallbackLabel = chosen.displayLabel)
                    } else if (slot.key == chosen.key) {
                        HomeSlot(index = slot.index, key = null, fallbackLabel = null)
                    } else slot
                }
                updatePrefs(prefs.copy(homeSlots = updatedSlots))
                showHome()
            }
            .show()
    }

    private fun hideApp(app: AppEntry) {
        val hidden = prefs.hiddenKeys.toMutableSet()
        hidden.add(app.key)
        updatePrefs(prefs.copy(hiddenKeys = hidden))
        reloadAppsAsync()
        Toast.makeText(this, "${app.displayLabel} disembunyikan", Toast.LENGTH_SHORT).show()
    }

    private fun showRenameDialog(app: AppEntry) {
        val input = EditText(this).apply {
            setText(app.displayLabel)
            setSelection(text.length)
        }
        AlertDialog.Builder(this)
            .setTitle("Ganti Nama:")
            .setView(input)
            .setPositiveButton("Simpan") { _, _ ->
                val newName = input.text.toString().trim()
                if (newName.isNotEmpty()) {
                    val map = prefs.customLabels.toMutableMap()
                    map[app.key] = newName
                    updatePrefs(prefs.copy(customLabels = map))
                    reloadAppsAsync()
                }
            }
            .setNegativeButton("Batal", null)
            .show()
    }

    private fun showSettingsDialog() {
        if (isFinishing || isDestroyed) return
        val now = System.currentTimeMillis()
        if (now - lastSettingsOpenTime < 500L) return
        if (activeSettingsDialog?.isShowing == true) return
        lastSettingsOpenTime = now

        val themeLabel = when (prefs.themeMode) {
            ThemeMode.DARK_SCRIM -> "Dark (Wallpaper Transparan)"
            ThemeMode.AMOLED_BLACK -> "AMOLED Solid Black"
            ThemeMode.LIGHT_SCRIM -> "Light (Wallpaper Transparan)"
        }

        val leftSwipeLabel = allApps.firstOrNull { it.key == prefs.swipeLeftApp }?.displayLabel ?: "Belum disetel"
        val rightSwipeLabel = allApps.firstOrNull { it.key == prefs.swipeRightApp }?.displayLabel ?: "Belum disetel"

        val settings = arrayOf(
            "Tema: $themeLabel",
            "Gesture Swipe Kiri: $leftSwipeLabel",
            "Gesture Swipe Kanan: $rightSwipeLabel",
            "Posisi Teks: ${prefs.alignment.name}",
            "Ukuran Teks: ${String.format("%.1fx", prefs.textScale)}",
            "Teks Tebal (Bold): ${if (prefs.boldText) "Aktif" else "Mati"}",
            "Jumlah App di Home: ${prefs.homeAppCount}",
            "Buka Keyboard Otomatis: ${if (prefs.autoShowKeyboard) "Aktif" else "Mati"}",
            "Auto Launch 1 Hasil: ${if (prefs.autoLaunchSingleMatch) "Aktif" else "Mati"}",
            "Kelola App Tersembunyi (${prefs.hiddenKeys.size})"
        )

        activeSettingsDialog = AlertDialog.Builder(this)
            .setTitle("⚙ Pengaturan Launcher")
            .setItems(settings) { _, which ->
                when (which) {
                    0 -> cycleTheme()
                    1 -> showPickGestureAppDialog(isLeft = true)
                    2 -> showPickGestureAppDialog(isLeft = false)
                    3 -> toggleAlignment()
                    4 -> toggleTextScale()
                    5 -> updatePrefs(prefs.copy(boldText = !prefs.boldText))
                    6 -> toggleHomeAppCount()
                    7 -> updatePrefs(prefs.copy(autoShowKeyboard = !prefs.autoShowKeyboard))
                    8 -> updatePrefs(prefs.copy(autoLaunchSingleMatch = !prefs.autoLaunchSingleMatch))
                    9 -> showHiddenAppsDialog()
                }
            }
            .setPositiveButton("Tutup", null)
            .show()
    }

    private fun cycleTheme() {
        val modes = ThemeMode.entries.toTypedArray()
        val nextIdx = (modes.indexOf(prefs.themeMode) + 1) % modes.size
        updatePrefs(prefs.copy(themeMode = modes[nextIdx]))
    }

    private fun toggleAlignment() {
        val alignments = TextAlignment.entries.toTypedArray()
        val nextIdx = (alignments.indexOf(prefs.alignment) + 1) % alignments.size
        updatePrefs(prefs.copy(alignment = alignments[nextIdx]))
    }

    private fun toggleTextScale() {
        val scales = floatArrayOf(0.9f, 1.0f, 1.15f, 1.3f)
        val currentIdx = scales.indexOfFirst { abs(it - prefs.textScale) < 0.05f }
        val nextIdx = if (currentIdx < 0) 1 else (currentIdx + 1) % scales.size
        updatePrefs(prefs.copy(textScale = scales[nextIdx]))
    }

    private fun toggleHomeAppCount() {
        val counts = arrayOf("4", "5", "6", "7", "8")
        AlertDialog.Builder(this)
            .setTitle("Jumlah App di Home:")
            .setItems(counts) { _, which ->
                updatePrefs(prefs.copy(homeAppCount = counts[which].toInt()))
            }
            .show()
    }

    private fun showHiddenAppsDialog() {
        if (prefs.hiddenKeys.isEmpty()) {
            Toast.makeText(this, "Tidak ada app yang disembunyikan", Toast.LENGTH_SHORT).show()
            return
        }
        val hiddenApps = catalog.loadLaunchableApps().filter { it.key in prefs.hiddenKeys }
        val names = hiddenApps.map { it.displayLabel }.toTypedArray()
        AlertDialog.Builder(this)
            .setTitle("Tap untuk Munculkan Kembali:")
            .setItems(names) { _, which ->
                val target = hiddenApps[which]
                val set = prefs.hiddenKeys.toMutableSet()
                set.remove(target.key)
                updatePrefs(prefs.copy(hiddenKeys = set))
                reloadAppsAsync()
                Toast.makeText(this, "${target.displayLabel} dimunculkan kembali", Toast.LENGTH_SHORT).show()
            }
            .setNegativeButton("Tutup", null)
            .show()
    }

    private fun updatePrefs(newPrefs: LauncherPrefs) {
        prefs = newPrefs
        prefsStore.save(newPrefs)
        applyTheme()
        if (showingDrawer) adapter.submitList(allApps) else showHome()
    }

    private fun resetToHome() {
        if (::searchBox.isInitialized) {
            searchBox.text?.clear()
        }
        hideKeyboard()
        showHome()
    }

    private fun launchApp(app: AppEntry) {
        resetToHome()
        dispatcher.dispatch(IntentSpec.LaunchApp(app.key), this)
    }

    private fun hideKeyboard() {
        val imm = getSystemService(Context.INPUT_METHOD_SERVICE) as InputMethodManager
        imm.hideSoftInputFromWindow(rootLayout.windowToken, 0)
    }

    private fun reloadAppsAsync() {
        bgExecutor.execute {
            val loaded = AppFilterSort.visibleDrawerApps(catalog.loadLaunchableApps(), prefs)
            runOnUiThread {
                val hasChanged = (allApps != loaded)
                allApps = loaded
                if (showingDrawer) {
                    val query = searchBox.text?.toString() ?: ""
                    if (hasChanged || query.isNotEmpty()) {
                        adapter.submitList(AppFilterSort.filterApps(allApps, query))
                    }
                } else if (hasChanged) {
                    buildHomeApps()
                }
            }
        }
    }

    private fun dpToPx(dp: Int): Int =
        (dp * resources.displayMetrics.density + 0.5f).toInt()
}

// -------------------------------------------------------------------------------------------------
// High-Performance 120Hz Zero-Allocation ViewHolder Recycling Adapter
// -------------------------------------------------------------------------------------------------
sealed class DrawerListItem {
    data class Header(val char: Char) : DrawerListItem()
    data class AppItem(val app: AppEntry) : DrawerListItem()
}

class AppListAdapter(
    private val onAppClick: (AppEntry) -> Unit,
    private val onAppLongClick: (AppEntry) -> Unit,
    private val getGravity: () -> Int,
    private val getTextScale: () -> Float,
    private val isBold: () -> Boolean,
    private val getFgColor: () -> Int,
    private val getAccentColor: () -> Int,
    private val dpToPx: (Int) -> Int
) : RecyclerView.Adapter<RecyclerView.ViewHolder>() {

    private val items = mutableListOf<DrawerListItem>()
    private val charPositions = mutableMapOf<Char, Int>()
    private var sortedSectionKeys: List<Char> = emptyList()

    companion object {
        private const val TYPE_HEADER = 0
        private const val TYPE_APP = 1
    }

    fun submitList(apps: List<AppEntry>) {
        items.clear()
        charPositions.clear()
        var currentSection: Char? = null

        apps.forEach { app ->
            val firstChar = app.displayLabel.firstOrNull()?.uppercaseChar() ?: '#'
            if (firstChar != currentSection) {
                currentSection = firstChar
                charPositions[firstChar] = items.size
                items.add(DrawerListItem.Header(firstChar))
            }
            items.add(DrawerListItem.AppItem(app))
        }
        sortedSectionKeys = charPositions.keys.sorted()
        notifyDataSetChanged()
    }

    fun findPositionForChar(ch: Char): Int {
        val exact = charPositions[ch]
        if (exact != null) return exact
        val next = sortedSectionKeys.firstOrNull { it >= ch }
        return if (next != null) charPositions[next] ?: 0 else 0
    }

    override fun getItemViewType(position: Int): Int {
        return when (items[position]) {
            is DrawerListItem.Header -> TYPE_HEADER
            is DrawerListItem.AppItem -> TYPE_APP
        }
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): RecyclerView.ViewHolder {
        val context = parent.context
        return if (viewType == TYPE_HEADER) {
            val tv = TextView(context).apply {
                layoutParams = ViewGroup.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT
                )
                setPadding(dpToPx(8), dpToPx(14), dpToPx(8), dpToPx(4))
                setTypeface(null, android.graphics.Typeface.BOLD)
            }
            HeaderViewHolder(tv)
        } else {
            val tv = TextView(context).apply {
                layoutParams = ViewGroup.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT
                )
                setPadding(dpToPx(8), dpToPx(10), dpToPx(16), dpToPx(10))
            }
            AppViewHolder(tv, onAppClick, onAppLongClick)
        }
    }

    override fun onBindViewHolder(holder: RecyclerView.ViewHolder, position: Int) {
        when (val item = items[position]) {
            is DrawerListItem.Header -> {
                val tv = (holder as HeaderViewHolder).textView
                tv.text = item.char.toString()
                tv.gravity = getGravity()
                tv.textSize = 12f * getTextScale()
                tv.setTextColor(getAccentColor())
            }
            is DrawerListItem.AppItem -> {
                val vh = holder as AppViewHolder
                val app = item.app
                vh.currentApp = app
                vh.textView.text = app.displayLabel
                vh.textView.gravity = getGravity()
                vh.textView.textSize = 16f * getTextScale()
                vh.textView.setTextColor(getFgColor())
                if (isBold()) vh.textView.setTypeface(null, android.graphics.Typeface.BOLD)
                else vh.textView.setTypeface(null, android.graphics.Typeface.NORMAL)
            }
        }
    }

    override fun getItemCount(): Int = items.size

    class HeaderViewHolder(val textView: TextView) : RecyclerView.ViewHolder(textView)
    class AppViewHolder(
        val textView: TextView,
        onAppClick: (AppEntry) -> Unit,
        onAppLongClick: (AppEntry) -> Unit
    ) : RecyclerView.ViewHolder(textView) {
        var currentApp: AppEntry? = null
        init {
            textView.setOnClickListener {
                currentApp?.let(onAppClick)
            }
            textView.setOnLongClickListener {
                currentApp?.let {
                    onAppLongClick(it)
                    true
                } ?: false
            }
        }
    }
}
