# Changelog

## v2.0 (1Root) - 2026-12-18

### Highlights
- **1Root rebrand**: new app identity (`com.one.root`), new name/icon/theme, version bumped to **2.0** (versionCode 36).
- **Dual-CVE support in one app**:
  - **CVE-2026-98260** (SELinux/KernelSU chain path)
  - **CVE-2026-99491** (Wacom/input path)
- **Profile picker overhaul**:
  - Auto-detect + manual profile selection
  - Profiles grouped by family (same family together)
  - **Tablets moved to a separate Tablets subfolder**
  - Badges for NEW / build tag / Android / One UI / TAB / verified status
- **Safer UX flow**:
  - Disclaimer/acceptance gate with scroll-to-bottom requirement
  - Clear root result dialogs (including PARKED guidance)
  - Profile verify indicator (Matched / Warning wrong profile)
  - Copy/export log from Root screen
- **Log export/copy**: use **Copy Log** on the Root screen to share diagnostics.
- **Newly added ports (unverified unless otherwise noted):**
  - **SM-A245F (Galaxy A24)** — `A245FXXSEGZK2` (`6.12.69-android16-6`), 98260 + 99491
  - **SM-X920 (Galaxy Tab S10 Ultra, Wi-Fi)** — `X920XXSBEZK3` (`6.1.162-android14-11`), 98260 + 99491, **TAB** badge

### Notes
- Profile support is per exact `uname -r` / build. Use Auto-detect or an exact matching profile.
- Root is not persistent; rebooting removes the runtime root state.
- Some profiles are unverified/experimental. Device behavior can vary by firmware/build.

### Safety
- Use at your own risk. Root/exploit operations can cause instability, bootloops, data loss, or device damage.
- Back up important data before testing.
