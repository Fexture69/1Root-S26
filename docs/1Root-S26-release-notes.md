# 1Root-S26 v1.1 — Release Notes

## Highlights
- **New universal 1Root-S26 app** (CVE-2026-99491) with **runtime device profiles** — one APK supports multiple supported builds.
- **Auto profile match** by device `uname -r`, with manual profile selection in-app.
- Added support for **S948BXXS7BZL3** (S26 Ultra) and **A366EXXSDDZK4** (Galaxy A36, experimental).

## Supported / bundled profiles (v1.1)
- **S26 Ultra (SM-S948)** · Android 17 · One UI 9.0 · `S948USQS7BZL5` — *Tested*
- **S26 Ultra (SM-S948)** · Android 17 · One UI 9.0 · `S948BXXS7BZL3` — *Not tested*
- **S26 Ultra (SM-S948)** · Android 17 · One UI 9.5 Beta 3 · `S948USQU7ZZLC` — *Tested*
- **S26 Ultra (SM-S948)** · Android 17 · One UI 9.5 Beta 3 · `S948BXXU7ZZLC` — *Tested*
- **S26+ (SM-S947)** · Android 17 · One UI 9.5 Beta 3 · `S947BXXU7ZZLC` — *Not tested*
- **Galaxy A36 (SM-A366)** · Android 15 · `A366EXXSDDZK4` — *Not tested (experimental)*

## App changes
- Rebranded app to **1Root-S26** (v1.0).
- Added **Device profile** picker (family/Android/One UI/build/badges).
- Added **Download OneSU Manager** button (downloads the pinned OneSU APK and opens installer).
- Added **live theme settings** (multiple palettes + Dark/AMOLED/Mono, saved).
- Auto soft reboot is **OFF by default**.
- Updated SU manager warning to use **OneSU**.
- Added **Credits** section in Info tab.


## Notes
- 99491 requires the matching build profile (offsets are per kernel build).
- If an exploit run fails, collect `/sdcard/cve99491.log` for debugging.
