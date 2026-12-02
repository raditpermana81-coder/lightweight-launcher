package com.lightweight.launcher.core.model

data class ComponentKey(
    val packageName: String,
    val className: String,
    val userSerial: Long = 0L
) {
    fun flatten(): String = "$userSerial/$packageName/$className"

    companion object {
        fun parse(raw: String): ComponentKey? {
            val trimmed = raw.trim(' ', '\t')
            if (trimmed.isEmpty()) return null

            val parts = trimmed.split('/')
            if (parts.size != 3) return null

            val serialStr = parts[0]
            if (serialStr.isEmpty() || !serialStr.all { it in '0'..'9' }) return null
            val serial = serialStr.toLongOrNull() ?: return null

            val pkg = parts[1]
            val cls = parts[2]
            if (!isValidSegment(pkg) || !isValidSegment(cls)) return null

            return ComponentKey(
                packageName = pkg,
                className = cls,
                userSerial = serial
            )
        }

        private fun isValidSegment(segment: String): Boolean {
            if (segment.isEmpty()) return false
            for (ch in segment) {
                if (ch.isWhitespace() || ch.isISOControl() || ch == '|' || ch == '=') {
                    return false
                }
            }
            return true
        }
    }
}
