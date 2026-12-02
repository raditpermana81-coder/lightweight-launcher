# Lightweight Launcher

Launcher Android minimalis untuk perangkat low-end. **Kotlin + Jetpack Compose**, arsitektur clean (core/domain, discovery, storage) dengan unit test.

## Fitur
- Daftar aplikasi dengan pencarian, filter & sort
- Favorit di home slot, swipe-up untuk app drawer
- Indikator baterai + Screen-On Time (SOT) di status bar kustom
- Preferensi tersimpan lokal (PrefsStore)

## Struktur
```
app/src/main/kotlin/.../core/domain/    logika filter, sort, launch intent
app/src/main/kotlin/.../core/storage/   persistensi preferensi
app/src/test/                           unit test domain & storage
```

## Build
Buka di Android Studio (SDK 35) atau `./gradlew assembleDebug`.

## Teknologi
Kotlin · Jetpack Compose · minSdk 31 / targetSdk 35 · JUnit
