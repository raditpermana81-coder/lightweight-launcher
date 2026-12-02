package com.lightweight.launcher.core.domain

import com.lightweight.launcher.core.model.AppEntry

data class SearchState(
    val query: String,
    val matches: List<AppEntry>,
    val autoLaunchTarget: AppEntry?
)

object SearchReducer {

    fun reduce(
        visibleApps: List<AppEntry>,
        query: String,
        autoLaunchSingleMatch: Boolean
    ): SearchState {
        val matches = AppFilterSort.filterApps(visibleApps, query)
        val hasNonBlankQuery = AppFilterSort.normalize(query).isNotEmpty()
        val autoLaunchTarget = if (autoLaunchSingleMatch && hasNonBlankQuery && matches.size == 1) {
            matches[0]
        } else {
            null
        }
        return SearchState(
            query = query,
            matches = matches,
            autoLaunchTarget = autoLaunchTarget
        )
    }

    fun imePrimaryTarget(matches: List<AppEntry>): AppEntry? = matches.firstOrNull()
}
