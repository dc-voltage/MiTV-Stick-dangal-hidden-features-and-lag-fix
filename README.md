# Xiaomi Mi TV Stick (MDZ-24-AA / dangal) — Deep Forensic Analysis, Hidden Features & Ultimate Lag Fix

> [!CAUTION]
> **IMPORTANT DISCLAIMER**
> 
> This repository and its linked content are strictly for educational and research purposes. We do not support, promote, or encourage any illegal activities or Terms of Service violations. Modifying your ODU/IDU devices or firmware carries inherent risks, including voiding your warranty or permanently bricking your device. Proceed entirely at your own risk. The devices used for this research were obtained from the second-hand/scrap market and are not associated with any active official ISP subscription. We strongly discourage anyone from retaining or modifying equipment that is still under an active service agreement.

[![Platform](https://img.shields.io/badge/Platform-Amlogic%20S805Y%20(txlx)-blue.svg)](https://www.amlogic.com/)
[![Android](https://img.shields.io/badge/OS-Android%20TV%209.0%20(Pie)-green.svg)](https://android.com)
[![DRM](https://img.shields.io/badge/Widevine-Level%201%20(L1)-success.svg)]()
[![Audio](https://img.shields.io/badge/Audio-Dolby%20MS12%20%2B%20DTS%20TruSurround-orange.svg)]()
[![License](https://img.shields.io/badge/License-MIT-purple.svg)](LICENSE)
[![Author](https://img.shields.io/badge/Author-DC%20VOLTAGE-red.svg)](https://github.com/dc-voltage)

A comprehensive engineering guide, forensic hardware audit, hidden features unlock, and performance optimization suite for the **Xiaomi Mi TV Stick 1080p** (Model: `MiTV-AXSO0`, Board Codename: `dangal`), based on the **Amlogic S805Y** quad-core SoC.

---

## 📑 Table of Contents

- [1. Hardware & System Specifications](#1-hardware--system-specifications)
- [2. Deep Forensic Analysis](#2-deep-forensic-analysis)
  - [Memory & Storage Layout](#memory--storage-layout)
  - [DRM & Media Decoders](#drm--media-decoders)
  - [Network & Port Audit](#network--port-audit)
- [3. Hidden Features & Engineering Menus](#3-hidden-features--engineering-menus)
  - [Amlogic Display Calibration](#amlogic-display-calibration)
  - [Mi TV Manager (RAM Booster & Storage Cleaner)](#mi-tv-manager-ram-booster--storage-cleaner)
  - [Built-in DLNA/SMB Media Explorer](#built-in-dlnasmb-media-explorer)
  - [Miracast Wireless Display Receiver](#miracast-wireless-display-receiver)
- [4. Hidden Audio Features & Activation](#4-hidden-audio-features--activation)
  - [Dolby MS12 DAP Architecture](#dolby-ms12-dap-architecture)
  - [DTS Audio Suite (Dialog Clarity, Bass Boost, TruSurround)](#dts-audio-suite-dialog-clarity-bass-boost-trusurround)
  - [Hardware 5-Band Graphic Equalizer](#hardware-5-band-graphic-equalizer)
  - [AGC Auto Volume Leveler (Night Mode)](#agc-auto-volume-leveler-night-mode)
- [5. Ultimate Lag Fix for 1GB RAM Sticks](#5-ultimate-lag-fix-for-1gb-ram-sticks)
  - [Capping Max Cached Processes](#capping-max-cached-processes)
  - [eMMC Flash Storage Trim](#emmc-flash-storage-trim)
  - [Telemetry Debloat](#telemetry-debloat)
  - [Ahead-of-Time (AOT) Native Machine Code Compilation](#ahead-of-time-aot-native-machine-code-compilation)
- [6. One-Click Automation Scripts](#6-one-click-automation-scripts)
- [7. Diagnostic Logs & Files Index](#7-diagnostic-logs--files-index)

---

## 1. Hardware & System Specifications

| Parameter | Technical Detail |
| :--- | :--- |
| **Model** | Xiaomi Mi TV Stick 1080p (`MiTV-AXSO0` / `MDZ-24-AA`) |
| **Product / Board** | `dangal` |
| **Platform / SoC** | Amlogic Meson `txlx` (Amlogic S805Y) |
| **CPU** | Quad-Core ARM Cortex-A53 up to 1.416 GHz (ARMv7-a 32-bit userland) |
| **GPU** | ARM Mali-450 MP3 (OpenGL ES 2.0 4c24f21) |
| **RAM** | 1.0 GB LPDDR4 + 256 MB ZRAM Swap |
| **Internal Storage**| 8 GB eMMC 5.1 Flash (4.4 GB user partition) |
| **Operating System**| Android TV 9.0 (Pie) / API Level 28 (`Build: PI.6036 release-keys`) |
| **Security Patch**  | 2021-06-05 |
| **Kernel**          | `Linux 4.9.113 #1 SMP PREEMPT armv7l` |
| **Verified Boot**   | AVB 1.1 State: `green`, dm-verity `enforcing` |
| **SELinux**         | `Enforcing` |

---

## 2. Deep Forensic Analysis

### Memory & Storage Layout
- **Total Physical RAM**: 1,014,724 KB (~1 GB)
- **Partitions**:
  - `/dev/root` (1.7 GB, ext4, System-as-root)
  - `/vendor` (173 MB, ext4, dm-verity)
  - `/product` (30 MB, ext4)
  - `/odm` (31 MB, ext4)
  - `/data` (4.4 GB, ext4)
  - `/cache` (232 MB, ext4)
  - `/mnt/vendor/param` (HDCP 2.2 firmware storage)
  - `/mnt/vendor/tee` (Hardware TEE key storage)

### DRM & Media Decoders
- **Google Widevine DRM**: Level 1 (L1) with Amlogic Hardware TEE backing (`android.hardware.drm@1.1-service.widevine`).
- **HDCP Status**: HDCP 2.2 active daemon (`hdcp_rx22`).
- **Hardware Video Decoders (`OMX.amlogic.*`)**:
  - `OMX.amlogic.hevc.decoder.awesome` & `.secure` (H.265 / HEVC up to 1080p60)
  - `OMX.amlogic.avc.decoder.awesome` & `.secure` (H.264 / AVC up to 1080p60)
  - `OMX.amlogic.vp9.decoder.awesome` & `.secure` (VP9 YouTube 1080p60)
  - `OMX.amlogic.mpeg2.decoder.awesome` & `OMX.amlogic.mpeg4.decoder.awesome`

### Network & Port Audit
- **Wi-Fi Chipset**: FN-Link Realtek Dual-Band Wi-Fi (`B8:4D:43:D0:75:6D`).
- **Open TCP Ports**:
  - `5555`: Android Debug Bridge (ADB)
  - `8008 / 8009 / 8443`: Google Cast V2 / Chromecast built-in
  - `6466 / 6467`: Android TV Remote Control Protocol v2
  - `9000`: Xiaomi SmartShare / PatchWall multicast listener
  - `6091`: Xiaomi MiLink cast service

---

## 3. Hidden Features & Engineering Menus

### Amlogic Display Calibration
Open the hidden hardware display tuning menu:
```bash
adb shell am start -n com.droidlogic.tv.settings/.display.DisplayActivity
```
* **HDMI Self-Adaptation**: Auto frame rate matching (24Hz / 50Hz / 60Hz) for judder-free movie playback.
* **Color Space**: Toggle between RGB, YCbCr444, YCbCr422, and 8-bit / 10-bit color.
* **HDR Policy**: Toggle HDR-to-SDR conversion and SDR-to-HDR upmapping.

### Mi TV Manager (RAM Booster & Storage Cleaner)
```bash
# Direct RAM Speedup
adb shell am start -a com.xiaomi.mitv.tvmanager.action.ONE_KEY_SPEEDUP

# Deep Storage Cleaner
adb shell am start -a com.xiaomi.mitv.tvmanager.action.CLEAN_DISK

# Full TV Manager Dashboard
adb shell am start -n com.xiaomi.mitv.tvmanager/.MainTvManagerActivity
```

### Built-in DLNA/SMB Media Explorer
Play movies directly from Windows shared folders or local NAS:
```bash
adb shell am start -n com.xiaomi.mitv.mediaexplorer/.NewScraperMainEntryActivity
```

### Miracast Wireless Display Receiver
Screen mirror directly from Windows laptops (Win + K) or non-Google phones:
```bash
adb shell am start -a com.xiaomi.mitv.MIRACAST
```

---

## 4. Hidden Audio Features & Activation

The device contains an advanced audio processing stack that is completely hidden in standard Android TV settings:

![Sound Settings Menu](sound_screen.png)

### Dolby MS12 DAP Architecture
Powered by `/vendor/lib/soundfx/libms12dapwrapper.so` (Dolby Labs MS12 Multistream Architecture). Decodes Dolby Digital (AC3), Dolby Digital Plus (E-AC3 with Atmos metadata), and post-processes stereo streams.

### DTS Audio Suite (Dialog Clarity, Bass Boost, TruSurround)
* **DTS Dialog Clarity**: Dramatically enhances human vocals and dialogue over background noise:
  ```bash
  adb shell settings put global sound_effect_dialog_clarity 2
  ```
* **DTS Bass Boost & TruSurround**:
  ```bash
  adb shell settings put global sound_effect_bass_boost 1
  adb shell settings put global sound_effect_surround 1
  adb shell settings put global virtual_surround 1
  ```

### Hardware 5-Band Graphic Equalizer
Hardware EQ frequencies: 100 Hz, 500 Hz, 1.5 kHz, 5 kHz, 10 kHz.
```bash
adb shell settings put global sound_effect_bass 60
adb shell settings put global sound_effect_treble 60
adb shell settings put global sound_effect_band1 60
adb shell settings put global sound_effect_band2 55
adb shell settings put global sound_effect_band3 55
adb shell settings put global sound_effect_band4 60
adb shell settings put global sound_effect_band5 60
```

### AGC Auto Volume Leveler (Night Mode)
Prevents loud volume spikes during explosions or commercials:
```bash
adb shell settings put global sound_effect_agc_on 1
```

---

## 5. Ultimate Lag Fix for 1GB RAM Sticks

### Capping Max Cached Processes
By default, Android TV attempts to keep **32 processes cached**, causing continuous memory thrashing on 1GB sticks. Capping it to **10** stops LowMemoryKiller freeze loops:
```bash
adb shell settings put global activity_manager_constants max_cached_processes=10
```

### eMMC Flash Storage Trim
Restores NAND write performance:
```bash
adb shell sm fstrim
```

### Telemetry Debloat
Free up ~60–80 MB of RAM by disabling unused analytics:
```bash
adb shell pm disable-user --user 0 com.miui.tv.analytics
adb shell pm disable-user --user 0 com.xiaomi.statistic
adb shell pm disable-user --user 0 com.xiaomi.mitv.handbook
adb shell pm disable-user --user 0 com.google.android.feedback
adb shell pm disable-user --user 0 com.xiaomi.android.tvsetup.partnercustomizer
adb shell pm disable-user --user 0 com.mitv.gallery
```

### Ahead-of-Time (AOT) Native Machine Code Compilation
Compile core packages into native ARM machine code to eliminate Just-In-Time (JIT) remote scroll lag:
```bash
adb shell cmd package compile -m speed -f com.google.android.tvlauncher
adb shell cmd package compile -m speed -f com.android.systemui
```

---

## 6. One-Click Automation Scripts

All companion shell scripts are provided in this repository:

1. **`open_hidden_menu.sh`**: Interactive terminal launcher to pop up any hidden engineering menu on your TV screen with one keystroke.
2. **`enable_audio_boost.sh`**: One-click script to activate DTS Dialog Clarity, Bass Boost, 3D Surround, and Equalizer.
3. **`apply_lag_fix.sh`**: One-click script to apply LMK process limits, storage TRIM, debloat, and AOT machine code compilation.

---

## 7. Diagnostic Logs & Files Index

The complete raw diagnostic dumps captured directly from the device are preserved in this repository:
- `getprop.txt` – Full Android system and hardware build properties.
- `all_packages.txt` – Exhaustive list of all installed system and OEM packages.
- `cpuinfo.txt` & `meminfo.txt` – Raw CPU architecture and memory allocation data.
- `disk_usage.txt` & `mounts.txt` – Storage partitions and mount points.
- `settings_global.txt`, `settings_system.txt`, `settings_secure.txt` – Complete Android settings database dumps.
- `stb_analysis_report.md` – Full forensic technical audit report.
- `hidden_features_report.md` – Comprehensive hidden activities and intent catalog.

---

## 👨‍💻 Author

**DC VOLTAGE**  
GitHub: [@dc-voltage](https://github.com/dc-voltage)
