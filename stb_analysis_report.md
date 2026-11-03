# IP STB / Android TV Deep Technical Analysis Report

An in-depth technical analysis was performed on the connected IP STB / media streaming device discovered on the local network at `192.168.28.12:5555`.

---

> [!NOTE]
> **Device Identity Confirmation:**  
> Although the current workspace is titled `airtel STB`, the hardware connected and authorized over ADB is a **Xiaomi Mi TV Stick 1080p (India Edition)** (Model: `MiTV-AXSO0`, Board Codename: `dangal`), powered by an **Amlogic S805Y** quad-core SoC running official **Android TV 9.0 (Pie)**. No pre-installed Airtel Xstream firmware or Airtel packages were detected on this unit.

---

## 1. System & Firmware Identity

| Parameter | Specification / Extracted Value |
| :--- | :--- |
| **Brand / Manufacturer** | Xiaomi (`ro.product.brand=Xiaomi`, `ro.product.manufacturer=Xiaomi`) |
| **Model Number** | `MiTV-AXSO0` (Mi TV Stick 1080p, Model MDZ-24-AA) |
| **Board / Product Codename** | `dangal` |
| **Platform** | Amlogic Meson `txlx` |
| **OS Version** | Android TV 9.0 (Pie) |
| **API / SDK Level** | SDK 28 (`ro.build.version.sdk=28`) |
| **Build ID / Software Version** | `PI.6036 release-keys` / `21.7.15.6036` (Built: July 15, 2021) |
| **Android Security Patch** | 2021-06-05 |
| **Kernel Version** | `Linux 4.9.113 #1 SMP PREEMPT Thu Jul 15 04:22:50 CST 2021 armv7l` |
| **Build Fingerprint** | `Xiaomi/dangal/dangal:9/PI/6036:user/release-keys` |
| **Verified Boot (AVB)** | AVB 1.1 State: `green` (Enforcing dm-verity) |
| **SELinux Status** | `Enforcing` |

---

## 2. Hardware Architecture & Performance

```
+------------------------------------------------------------------------+
|                          Amlogic S805Y (txlx)                          |
|  +------------------------------------------------------------------+  |
|  |  CPU: 4x ARM Cortex-A53 @ up to 1.416 GHz (BogoMIPS: 56.64)      |  |
|  |  Instruction Set: ARMv7-a (32-bit userland on 64-bit core)       |  |
|  +------------------------------------------------------------------+  |
|  |  GPU: ARM Mali-450 MP3 (OpenGL ES 2.0 4c24f21)                  |  |
|  +------------------------------------------------------------------+  |
|  |  RAM: 1.0 GB LPDDR4 (1,014,724 kB total) + 256 MB ZRAM Swap      |  |
|  +------------------------------------------------------------------+  |
|  |  Storage: 8 GB eMMC 5.1 Flash (4.4 GB user partition)            |  |
+------------------------------------------------------------------------+
```

### CPU & Thermal Profile
- **SoC**: Amlogic S805Y (designed specifically for compact HDMI dongles/sticks).
- **Core Configuration**: 4 Cores, ARM Cortex-A53 (`CPU part: 0xd03`, `revision: 4`).
- **Clock Governors & Range**: Frequency steps: `100MHz, 250MHz, 500MHz, 667MHz, 1000MHz, 1200MHz, 1296MHz, 1416MHz`. Active governor: `interactive`.
- **System Temperature**: Normal thermal zone at ~`42.4°C`.

### Memory Architecture
- **Physical RAM**: 1,014,724 kB (~1.0 GB).
- **Available RAM**: ~233 MB during standard idle.
- **ZRAM Compressed Swap**: 262,140 kB (~256 MB) total, ~140 MB actively allocated.
- **Dalvik Heap Size**: Start: 8 MB, Heap Growth Limit: 80 MB, Max Heap Size: 384 MB.

---

## 3. Storage & Partition Layout

The eMMC flash storage is formatted with `ext4` partitions under Android's system-as-root scheme:

| Partition / Mount Point | Device Node | Total Size | Used | Free | Purpose |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `/` (System Root) | `/dev/root` | 1.7 GB | 1.4 GB | 337 MB | Read-only Android System image |
| `/vendor` | `/dev/block/dm-1` | 173 MB | 138 MB | 32 MB | Vendor drivers, HALs & OMX codecs |
| `/product` | `/dev/block/product` | 30 MB | 14 MB | 15 MB | OEM configurations & customizations |
| `/odm` | `/dev/block/odm` | 31 MB | 472 KB | 30 MB | ODM board device definitions |
| `/data` | `/dev/block/data` | 4.4 GB | 1.7 GB | 2.6 GB | User storage & installed apps |
| `/cache` | `/dev/block/cache` | 232 MB | 17 MB | 207 MB | OTA cache & temporary system files |
| `/metadata` | `/dev/block/metadata` | 11 MB | 40 KB | 11 MB | Encryption & storage metadata |
| `/mnt/vendor/param` | `/dev/block/param` | N/A | N/A | N/A | HDCP 2.2 firmware (`firmware.le`) |
| `/mnt/vendor/tee` | `/dev/block/tee` | N/A | N/A | N/A | Hardware TEE (Widevine / Keymaster) |
| `/mnt/vendor/tvinfo` | `/dev/block/tvinfo` | N/A | N/A | N/A | Factory calibration & serial data |
| `/mnt/vendor/persist`| `/dev/block/persist`| N/A | N/A | N/A | Persistent calibration (MACs, BT) |

---

## 4. Display, Graphics & Video Engine

```mermaid
flowchart LR
    A["Android UI (SurfaceFlinger)"] -->|Rendered at 1280x720 60Hz| B["Amlogic Hardware Video Engine (amlvideo2/ppmgr)"]
    C["Streaming Video (H.265 / VP9 / H.264)"] -->|Hardware Decoded up to 1080p60| B
    B -->|HDMI TX / HDCP 2.2| D["Connected TV / Monitor Display (1080p60)"]
```

- **UI Rendering Resolution**: `1280x720` @ 60.00 Hz (DPI: 213 tvdpi).
  > [!TIP]
  > 720p UI rendering is an intentional memory-saving optimization standard on 1 GB Android TV sticks. Video streams (Netflix, YouTube, Hotstar) are decoded directly into native 1080p hardware overlay planes.
- **HDMI Hardware Controller**: Amlogic HDMI TX supporting up to **1080p @ 60fps** with HDMI-CEC (`android.hardware.tv.cec@1.0-service`).
- **GPU Renderer**: ARM Mali-450 MP3 with OpenGL ES 2.0 driver.

---

## 5. DRM, Content Protection & Codecs

### DRM & Security Services
- **Google Widevine DRM**: Widevine Modular DRM L1 (`android.hardware.drm@1.1-service.widevine`) backed by Amlogic hardware TEE and Keymaster 3.0.
- **HDCP Status**: HDCP 2.2 engine active (`hdcp_rx22` daemon loaded from `/mnt/vendor/param/firmware.le`).
- **ClearKey DRM**: `android.hardware.drm@1.1-service.clearkey`.
- **Broadcast CAS**: `android.hardware.cas@1.0-service`.

### Hardware Video Decoders (`OMX.amlogic.*`)
- **HEVC / H.265**: `OMX.amlogic.hevc.decoder.awesome` & `OMX.amlogic.hevc.decoder.awesome.secure` (up to 1080p60).
- **AVC / H.264**: `OMX.amlogic.avc.decoder.awesome` & `OMX.amlogic.avc.decoder.awesome.secure` (up to 1080p60).
- **VP9**: `OMX.amlogic.vp9.decoder.awesome` & `OMX.amlogic.vp9.decoder.awesome.secure` (YouTube 1080p60).
- **MPEG-2 & MPEG-4**: `OMX.amlogic.mpeg2.decoder.awesome`, `OMX.amlogic.mpeg4.decoder.awesome`.

### Audio Subsystem & Formats
- **Dolby Audio**: Hardware decode & passthrough for AC-3 (Dolby Digital) and E-AC-3 (Dolby Digital Plus).
- **DTS Sound**: Dedicated hardware DTS-HD decoder (`OMX.amlogic.audio.decoder.dtshd`).
- **Bitstream Passthrough**: Raw IEC61937 bitstream passthrough via HDMI ARC.

---

## 6. Network & Wireless Connectivity

### Wi-Fi Configuration
- **Module / Vendor**: Realtek dual-band Wi-Fi module manufactured by **FN-Link** (`B8:4D:43:D0:75:6D`).
- **Connected SSID**: `NOKIA 2.4Gz` (BSSID: `60:98:49:F0:F3:BA`).
- **Link Speed & Signal**: 150 Mbps on 2412 MHz (Channel 1), RSSI `-10 dBm` (excellent link).
- **Historical Wi-Fi Profiles**:
  1. `NOKIA 2.4Gz` (Current)
  2. `JIO-KULANJIKOMPIL`
  3. `KGS`
  4. `jio` (Hidden)
  5. `OpenWrt`

### Open Network Ports & Services
| Port / Protocol | Service / Daemon | Purpose |
| :--- | :--- | :--- |
| **5555 / TCP** | `adbd` (Android Debug Bridge) | Remote ADB management & shell access |
| **8008 / TCP** | Google Cast HTTP (`cast_shell`) | Chromecast Built-in setup and DIAL device info |
| **8009 / TCP** | Google Cast TLS | Encrypted CastV2 control channel |
| **8443 / TCP** | Google Cast HTTPS | Web and media casting |
| **6466, 6467 / TCP**| Android TV Remote Service | Android TV Remote Control app pairing & commands |
| **9000 / TCP** | Xiaomi MiTV / SmartShare | Xiaomi wireless display & PatchWall discovery |
| **6091 / TCP** | Xiaomi MiLink | Xiaomi multimedia cast protocol |

### Bluetooth
- **Bluetooth Stack**: Bluetooth 4.2 / BLE (`android.hardware.bluetooth@1.0-service`).
- **Paired Peripherals**: Xiaomi Voice Remote Controller (`MiPro`, MAC: `20:72:A9:21:D2:ED`).

---

## 7. Installed Applications & Ecosystem

The device runs the official Android TV Leanback launcher alongside Xiaomi's PatchWall regional launcher services:

- **Pre-installed OTT & Streaming Apps**:
  - **Netflix**: `com.netflix.ninja`
  - **Amazon Prime Video**: `com.amazon.amazonvideo.livingroom`
  - **Disney+ Hotstar**: `in.startv.hotstar`
  - **SonyLIV**: `com.sonyliv`
  - **YouTube TV & Music**: `com.google.android.youtube.tv`, `com.google.android.youtube.tvmusic`
- **System TV Services**:
  - `mitv.service` / `com.mitv.tvhome.atv` (PatchWall home interface)
  - `com.xiaomi.mitv.mediaexplorer` / `com.xiaomi.mitv.tvmanager`
  - `com.google.android.katniss` (Google Assistant Voice Search)
  - `com.google.android.apps.mediashell` (Chromecast receiver)

---

## Summary of Diagnostic Files Saved Locally

All raw diagnostic dumps have been captured directly in `/home/dc/Documents/airtel STB/`:
- `getprop.txt` (Complete Android build and hardware properties)
- `all_packages.txt` & `third_party_packages.txt` (Full package listing)
- `cpuinfo.txt`, `meminfo.txt`, `disk_usage.txt` (Processor, RAM, and flash usage)
- `mounts.txt` (Complete filesystem mount table)
- `top_processes.txt` (Real-time CPU and process execution snapshot)
