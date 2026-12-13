# mi-fix-notif

## 📌 Introduction
This script aims to **fix delayed or missing notifications** on Xiaomi devices running MIUI/HyperOS, where **MIUI Optimization**, **PowerKeeper** and Android's **Doze Mode** can restrict apps in the background.

The script will:
- Back up the settings it changes.
- Add messaging, email, banking and other selected apps to the background **whitelists**.
- Disable MIUI Optimization and background power saving.
- Adjust related sync, wake-up and vibration settings.
- Reset PowerKeeper to apply the changes.

> ⚠️ Resetting PowerKeeper may also clear the battery settings you chose for individual apps. These **cannot** be restored by `restore.cmd`.

---

## ⚙️ Requirements
- A Xiaomi device running MIUI/HyperOS.
- **USB debugging** enabled in Developer options. If settings are reported as `FAILED`, also enable **USB debugging (Security settings)**, then **reboot the phone** and try again. Some HyperOS versions may still block these changes.
- A Windows computer with **ADB** installed and added to `PATH`.
- A USB connection between the phone and the computer.

---

## 🛠 How to Use
1. Clone or download this repository. Keep all files in the same folder.
2. Connect **one** phone via USB and accept the USB debugging prompt.
3. Check that the phone is listed as `device`:
   ```sh
   adb devices
   ```
4. Run `fast-tweak.cmd`. Each setting is reported as `OK` or `FAILED`.

### macOS / Linux
```sh
adb push 0.txt /data/local/tmp/0.txt
adb shell sh /data/local/tmp/0.txt
```

---

## ↩️ Restore
Run `restore.cmd`, then reboot the phone. On macOS / Linux:
```sh
adb push restore.txt /data/local/tmp/restore.txt
adb shell sh /data/local/tmp/restore.txt
```

The backup is stored on the phone at `/data/local/tmp/mi-fix-notif.backup`. It is created on the first run and kept until you restore.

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
| `fast-tweak.cmd` | Runs `0.txt` on the phone from Windows |
| `0.txt` | Backs up and changes the settings |
| `restore.cmd` | Runs `restore.txt` on the phone from Windows |
| `restore.txt` | Restores the backed-up settings |
