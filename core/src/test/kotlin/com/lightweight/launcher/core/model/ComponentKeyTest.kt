package com.lightweight.launcher.core.model

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotEquals
import org.junit.Assert.assertNull
import org.junit.Test

class ComponentKeyTest {

    @Test
    fun flatten_formatsPrimaryAndSecondaryUserSerials() {
        val primary = ComponentKey("com.whatsapp", "com.whatsapp.Main", 0L)
        val work = ComponentKey("com.whatsapp", "com.whatsapp.Main", 10L)

        assertEquals("0/com.whatsapp/com.whatsapp.Main", primary.flatten())
        assertEquals("10/com.whatsapp/com.whatsapp.Main", work.flatten())
    }

    @Test
    fun parse_acceptsValidPrimaryWorkInnerAndShortClassNames() {
        assertEquals(
            ComponentKey("com.whatsapp", "com.whatsapp.Main", 0L),
            ComponentKey.parse("0/com.whatsapp/com.whatsapp.Main")
        )
        assertEquals(
            ComponentKey("com.whatsapp", "com.whatsapp.Main", 10L),
            ComponentKey.parse("10/com.whatsapp/com.whatsapp.Main")
        )
        assertEquals(
            ComponentKey("com.foo", "com.foo.Outer\$Inner", 0L),
            ComponentKey.parse("0/com.foo/com.foo.Outer\$Inner")
        )
        assertEquals(
            ComponentKey("com.foo", ".MainActivity", 0L),
            ComponentKey.parse("0/com.foo/.MainActivity")
        )
        assertEquals(
            ComponentKey("com.a", "com.a.B", 0L),
            ComponentKey.parse("  0/com.a/com.a.B \t ")
        )
    }

    @Test
    fun parse_rejectsMalformedKeys() {
        val invalid = listOf(
            "",
            "   ",
            "-1/com.a/com.a.B",
            "+0/com.a/com.a.B",
            "abc/com.a/com.a.B",
            "99999999999999999999999/com.a/com.a.B",
            "com.a/com.a.B",
            "0/com.a/com.a.B/extra",
            "0/com.a//com.a.B",
            "/com.a/com.a.B",
            "0//com.a.B",
            "0/com.a/",
            "0 /com.a/com.a.B",
            "0/ com.a/com.a.B",
            "0/com.a/com.a.B\n",
            "0/com.a/com.a.B\u0000",
            "0/com.a|x/com.a.B",
            "0/com.a/com.a=B"
        )
        for (raw in invalid) {
            assertNull("Expected null for '$raw'", ComponentKey.parse(raw))
        }
    }

    @Test
    fun equality_distinguishesDifferentUserSerials() {
        val primary = ComponentKey("com.whatsapp", "com.whatsapp.Main", 0L)
        val clone = ComponentKey("com.whatsapp", "com.whatsapp.Main", 999L)

        assertNotEquals(primary, clone)
        assertEquals(primary, ComponentKey("com.whatsapp", "com.whatsapp.Main"))
    }
}
