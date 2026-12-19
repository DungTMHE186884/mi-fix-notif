# mi-fix-notif

## 📌 Introduction
This script aims to **fix delayed or missing notifications** on Xiaomi devices running MIUI/HyperOS.

On HyperOS, the main cause is the built-in app freezer (**GreezeManager / Millet**). When an app goes to the background or the screen turns off, it freezes the app and **cuts its network**, so the app only reconnects when you open it again. It also freezes **Google Play Services**, which delivers push notifications for most apps, especially on China ROMs.

The script will:
- Back up the settings it changes.
- Add messaging, email, banking and other selected apps to the background **whitelists** (used by older MIUI versions).
- Disable MIUI Optimization and background power saving.
- Adjust related sync, wake-up and vibration settings.
- On HyperOS, add **Google Play Services** to the list of apps the freezer skips.

---

## ⚙️ Requirements
- A Xiaomi device running MIUI/HyperOS.
- **USB debugging** enabled in Developer options. If settings are reported as `FAILED`, also enable **USB debugging (Security settings)**, then **reboot the phone** and try again. Some HyperOS versions may still block these changes.
- A Windows computer with **ADB** installed and added to `PATH`.
- A USB connection between the phone and the computer.

---

## 🛠 How to Use
1. On the phone, for each app you need notifications from, open **Settings → Apps → the app → Battery saver** and choose **No restrictions**. Also turn on **Autostart**. This is what stops HyperOS from freezing the app.
2. **Open each of those apps once.** Changing the battery setting force-stops the app, and a stopped app cannot receive notifications until it is opened.
3. Connect **one** phone via USB and accept the USB debugging prompt.
4. Check that the phone is listed as `device`:
   ```sh
   adb devices
   ```
5. Run `fast-tweak.cmd`. Each setting is reported as `OK` or `FAILED`.
6. Reboot the phone.

### macOS / Linux
```sh
adb push 0.txt /data/local/tmp/0.txt
adb push gms.txt /data/local/tmp/gms.txt
adb shell sh /data/local/tmp/0.txt
adb shell sh /data/local/tmp/gms.txt add
```

---

## 🔁 Check and fix
Run `keep-gms.cmd` when notifications seem late, after rebooting, and after changing **any** app's battery setting. It:
1. Adds **Google Play Services** back to the freezer list. HyperOS drops it whenever an app's battery setting changes.
2. Checks whether Google Play Services is connected to the push server.
3. For each app in the `watch` list in `check.txt`, reports whether it is **force-stopped**, may be **frozen in the background**, has **Autostart** off, or has **notifications** off, and what to do.

The check changes nothing. To check other apps, add their package names to `watch` in `check.txt`.

On macOS / Linux:
```sh
adb push gms.txt /data/local/tmp/gms.txt
adb push check.txt /data/local/tmp/check.txt
adb shell sh /data/local/tmp/gms.txt add
adb shell sh /data/local/tmp/check.txt
```

**For more stable notifications**, also lock the apps in **Recents** (long-press the app's card, then tap the lock), so clearing Recents does not close them.

---

## ↩️ Restore
Run `restore.cmd`, then reboot the phone. On macOS / Linux:
```sh
adb push restore.txt /data/local/tmp/restore.txt
adb push gms.txt /data/local/tmp/gms.txt
adb shell sh /data/local/tmp/gms.txt remove
adb shell sh /data/local/tmp/restore.txt
```

The backup is stored on the phone at `/data/local/tmp/mi-fix-notif.backup`. It is created on the first run and kept until you restore.

---

## 🔍 Troubleshooting
- **Still no notifications from one app:** run `keep-gms.cmd` and follow the lines marked with `!`. Also make sure you did not swipe the app away in Recents.
- **Testing with Telegram or Zalo:** they may not send notifications to your phone while their computer app is running. Ask someone else to message you, with the computer app fully closed.
- **Older versions of this script** reset PowerKeeper (`pm clear com.miui.powerkeeper`). That erased the apps set to **No restrictions** from the freezer list, even though Settings still shows them as unrestricted. To fix this, change each app's battery setting to another option and back to **No restrictions**, then run `keep-gms.cmd`.

---

## 🔧 Customize
Edit `0.txt`, keeping **LF** line endings:
- **Add an app you installed:** add a keyword to `words`, or a whole part of its package name to `parts`.
- **Add a preinstalled app:** add its exact package name to `preinstalled`.
- **Still delayed?** Remove the `#` before `dumpsys deviceidle disable` to turn off Doze. This uses more battery, and `restore.cmd` does not undo it. To turn Doze back on, run `adb shell dumpsys deviceidle enable`.

---

## 📁 Files
| File | Purpose |
|---|---|
| `fast-tweak.cmd` | Runs `0.txt` and `gms.txt add` on the phone from Windows |
| `0.txt` | Backs up and changes the settings |
| `gms.txt` | Adds or removes Google Play Services in the HyperOS freezer list |
| `keep-gms.cmd` | Runs `gms.txt add` and `check.txt`; use when notifications seem late |
| `check.txt` | Reports why watched apps may miss notifications; changes nothing |
| `restore.cmd` | Runs `gms.txt remove` and `restore.txt` from Windows |
| `restore.txt` | Restores the backed-up settings |
