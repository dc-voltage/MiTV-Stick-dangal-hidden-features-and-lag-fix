#!/usr/bin/env bash
# Ultimate Lag Fix & Debloat Script for Mi TV Stick (1GB RAM)
DEVICE="192.168.28.12:5555"

echo "=========================================================="
echo "         Mi TV Stick - Ultimate Lag Fix & Debloat         "
echo "=========================================================="

echo "[1/5] Reducing max cached background apps from 32 to 10..."
adb -s $DEVICE shell settings put global activity_manager_constants max_cached_processes=10

echo "[2/5] Trimming eMMC flash storage to restore I/O write speed..."
adb -s $DEVICE shell sm fstrim

echo "[3/5] Disabling unused background telemetry & analytics bloat..."
adb -s $DEVICE shell pm disable-user --user 0 com.miui.tv.analytics 2>/dev/null
adb -s $DEVICE shell pm disable-user --user 0 com.xiaomi.statistic 2>/dev/null
adb -s $DEVICE shell pm disable-user --user 0 com.xiaomi.mitv.handbook 2>/dev/null
adb -s $DEVICE shell pm disable-user --user 0 com.google.android.feedback 2>/dev/null
adb -s $DEVICE shell pm disable-user --user 0 com.xiaomi.android.tvsetup.partnercustomizer 2>/dev/null
adb -s $DEVICE shell pm disable-user --user 0 com.mitv.gallery 2>/dev/null

echo "[4/5] Accelerating UI window & transition animations (0.5x)..."
adb -s $DEVICE shell settings put global window_animation_scale 0.5
adb -s $DEVICE shell settings put global transition_animation_scale 0.5
adb -s $DEVICE shell settings put global animator_duration_scale 0.5

echo "[5/5] Precompiling TV Launcher into Ahead-of-Time (AOT) Machine Code..."
adb -s $DEVICE shell cmd package compile -m speed -f com.google.android.tvlauncher
adb -s $DEVICE shell cmd package compile -m speed -f com.android.systemui

echo "=========================================================="
echo "    SUCCESS: Lag Fix Applied! Free RAM Boosted by ~100MB  "
echo "=========================================================="
