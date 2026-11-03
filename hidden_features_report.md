# Hidden Features, Engineering Menus & Secret Activities Catalog

A comprehensive analysis of the internal components on this **Xiaomi Mi TV Stick (`MiTV-AXSO0` / `dangal`)** revealed numerous hidden engineering menus, secret activity intents, optimization toggles, and undocumented system services.

---

## 1. Secret Engineering & Calibration Menus

These activities are hidden from the standard Android TV Leanback UI but are fully exported and accessible via ADB intent calls:

### A. Amlogic Advanced Display & Screen Calibration
Amlogic's internal display settings menu allows granular control over hardware video processing:
```bash
adb shell am start -n com.droidlogic.tv.settings/.display.DisplayActivity
```
* **Capabilities**:
  * **Screen Position & Zoom**: Overscan correction for older TVs.
  * **HDMI Self-Adaptation**: Automatically matches TV refresh rate (24Hz / 50Hz / 60Hz) to content frame rate for judder-free playback.
  * **Color Space & Depth**: Toggle between RGB, YCbCr444, YCbCr422, and 8-bit / 10-bit color.
  * **HDR Policy**: Toggle HDR-to-SDR conversion and SDR-to-HDR upmapping.

---

### B. Amlogic Sound Mode & 5-Band Hardware Equalizer
Hidden audio processing suite for the Amlogic SoC:
```bash
adb shell am start -n com.droidlogic.tv.soundeffectsettings/.SoundModeActivity
```
* **Capabilities**:
  * Sound profiles: Standard, Music, Movie, News, User.
  * 5-band manual graphic equalizer (100Hz, 500Hz, 1.5kHz, 5kHz, 10kHz).
  * Virtual Surround sound & Bass Boost toggles.
  * Audio balance and dialogue clarity enhancements.

---

### C. Mi Audio Debug Tool
A privileged system audio test tool located at `/system/priv-app/AudioDebugTool`:
```bash
adb shell am start -n com.xiaomi.android.TV.audio/.MainActivity
```
* **Capabilities**:
  * Real-time audio stream monitoring (PCM, AC3, EAC3).
  * Audio buffer size verification and hardware latency profiling.

---

### D. Mi TV Manager (RAM Booster & Storage Deep Clean)
Xiaomi's maintenance suite is built-in but does not have a visible icon in the Google Leanback launcher:
* **One-Key RAM Speedup**:
  ```bash
  adb shell am start -a com.xiaomi.mitv.tvmanager.action.ONE_KEY_SPEEDUP
  ```
* **Storage Cache Cleaner**:
  ```bash
  adb shell am start -a com.xiaomi.mitv.tvmanager.action.CLEAN_DISK
  ```
* **Full TV Manager Dashboard**:
  ```bash
  adb shell am start -n com.xiaomi.mitv.tvmanager/.MainTvManagerActivity
  ```

---

### E. Built-in Network Media Explorer (DLNA / SMB / Windows Shares)
The pre-installed `com.xiaomi.mitv.mediaexplorer` package contains a full DLNA/SMB media player:
```bash
adb shell am start -n com.xiaomi.mitv.mediaexplorer/.NewScraperMainEntryActivity
```
* **Capabilities**:
  * Discovers network-shared folders (Windows Samba / NAS / routers with USB drives).
  * Streams videos directly over the local network using hardware acceleration without needing third-party players like VLC or Nova.

---

### F. Wireless Display (Miracast / Screen Mirroring Receiver)
While Google Cast is always active, the device also includes Xiaomi's native Miracast sink receiver:
```bash
adb shell am start -a com.xiaomi.mitv.MIRACAST
```
* **Capabilities**: Allows screen projection from Windows laptops (Win + K) and Android phones that do not support Google Chromecast.

---

### G. TV Lock & Factory Password Override
Xiaomi TV Lock package contains a hidden factory password reset interface:
```bash
adb shell am start -n com.mitv.tvlock/.TVLockFactoryPasswordActivity
```

---

### H. Direct Developer Options & All-Apps Manager
Bypass navigating through Android TV settings:
* **Developer Options**:
  ```bash
  adb shell am start -n com.android.tv.settings/.system.development.DevelopmentActivity
  ```
* **All System & User Apps Manager**:
  ```bash
  adb shell am start -n com.android.tv.settings/.device.apps.AllAppsActivity
  ```

---

### I. Hidden Android Pie Easter Egg Game
The secret flying Android robot mini-game (MLand) is embedded inside SystemUI:
```bash
adb shell am start -n com.android.systemui/.egg.MLandActivity
```

---

## 2. Secret Hardware Video Streaming Player

The stock video player (`com.mitv.videoplayer`) can stream direct HTTP/HTTPS URLs with full hardware decoding (`OMX.amlogic.hevc.decoder.awesome`):
```bash
adb shell am start -a android.intent.action.VIEW -d "http://example.com/video.mp4" -t "video/*" -n com.mitv.videoplayer/.VideoPlayerActivity
```
Also supports the secret test intent:
```bash
adb shell am start -a tv.intent.action.test.AABBCCDD
```

---

## 3. Hidden Settings & Optimization Toggles

The settings database inspection revealed key system toggles that can be enabled via ADB:

| Feature | Current State | Enable Command via ADB |
| :--- | :--- | :--- |
| **HDMI-CEC Control** | `Disabled (0)` | `adb shell settings put global hdmi_control_enabled 1` |
| **HDMI ARC Audio Return** | `Disabled (0)` | `adb shell settings put global enable_arc_audio 1` |
| **Wi-Fi Display (Miracast)**| `Disabled (0)` | `adb shell settings put global wifi_display_on 1` |

---

## 4. RAM & Performance Optimization (Recommended for 1GB Sticks)

Because this stick operates on **1.0 GB RAM**, background telemetry processes consume significant memory. The following non-essential telemetry services can be disabled safely:

```bash
# Disable Xiaomi background analytics
adb shell pm disable-user --user 0 com.miui.tv.analytics
adb shell pm disable-user --user 0 com.xiaomi.statistic

# Speed up UI transitions (reduces sluggishness)
adb shell settings put global window_animation_scale 0.5
adb shell settings put global transition_animation_scale 0.5
adb shell settings put global animator_duration_scale 0.5
```
> [!TIP]
> Disabling `com.miui.tv.analytics` and `com.xiaomi.statistic` frees up ~60–80 MB of RAM and reduces CPU wakeups, making navigation noticeably smoother.
