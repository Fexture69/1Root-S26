# 1Root-S26 — How to Use

## Before you start
- Supported target: **Samsung Galaxy S26 family** (supported builds/profiles only).
- Install **Shizuku** and start it.
- Install **OneSU Manager** (use the in-app “Download OneSU Manager” button, or the official OneSU release).
- Use the correct device profile (the app auto-matches by `uname -r` when possible).

## Steps
1. **Open 1Root-S26**.
2. In **Setup**, confirm **Device profile** matches your device/build.
   - If needed, tap it and select the correct profile manually.
3. Tap **Shizuku access** and grant permission.
4. (Recommended) Tap **Download OneSU Manager** and install OneSU if you don’t have it.
5. Select **OneSU** as the SU manager.
6. Tap **Deploy payload**.
7. Tap **Start exploit / Run** and wait for logs.
8. When finished, open **OneSU Manager**.
9. If root/modules need activation, do a **soft reboot** (or use the manager’s normal flow).

## If something fails
- Check the **Console** tab for errors.
- Export/share `/sdcard/cve99491.log` for debugging.
- Make sure you selected the correct profile for your exact build (`uname -r`).
- “Not tested” profiles may need validation/fixes.

## Notes
- Auto soft reboot is OFF by default.
- Only use **OneSU** (other kernel managers may not work / may cause issues).
