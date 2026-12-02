package com.lightweight.launcher.ui

import android.view.MotionEvent
import android.view.View
import kotlin.math.abs

class SwipeUpListener(
    private val swipeThresholdDp: Float = 60f,
    private val onSwipeUp: () -> Unit
) : View.OnTouchListener {
    private var startY = 0f
    private var startX = 0f
    private var density = 1f

    override fun onTouch(v: View, event: MotionEvent): Boolean {
        density = v.resources.displayMetrics.density
        return when (event.action) {
            MotionEvent.ACTION_DOWN -> {
                startY = event.rawY
                startX = event.rawX
                false
            }
            MotionEvent.ACTION_UP -> {
                val dy = startY - event.rawY
                val dx = abs(startX - event.rawX)
                val thresholdPx = swipeThresholdDp * density
                if (dy > thresholdPx && dy > dx) {
                    onSwipeUp()
                    true
                } else false
            }
            else -> false
        }
    }
}
