#!/usr/bin/env bash
# One-Click Audio Enhancer for Mi TV Stick (Dangal / Amlogic S805Y)
DEVICE="192.168.28.12:5555"

echo "=========================================================="
echo "    Mi TV Stick - Activating Hidden Audio Enhancements    "
echo "=========================================================="

echo "[1/7] Enabling DTS Dialog Clarity (High - Level 2)..."
adb -s $DEVICE shell settings put global sound_effect_dialog_clarity 2

echo "[2/7] Enabling DTS Bass Boost & TruSurround..."
adb -s $DEVICE shell settings put global sound_effect_bass_boost 1
adb -s $DEVICE shell settings put global sound_effect_surround 1

echo "[3/7] Enabling Virtual Surround 3D Spatial Audio..."
adb -s $DEVICE shell settings put global virtual_surround 1

echo "[4/7] Enabling AGC / Night Mode (Auto Volume Leveler)..."
adb -s $DEVICE shell settings put global sound_effect_agc_on 1

echo "[5/7] Tuning Hardware 5-Band Equalizer & Bass/Treble..."
adb -s $DEVICE shell settings put global sound_effect_bass 60
adb -s $DEVICE shell settings put global sound_effect_treble 60
adb -s $DEVICE shell settings put global sound_effect_band1 60
adb -s $DEVICE shell settings put global sound_effect_band2 55
adb -s $DEVICE shell settings put global sound_effect_band3 55
adb -s $DEVICE shell settings put global sound_effect_band4 60
adb -s $DEVICE shell settings put global sound_effect_band5 60

echo "[6/7] Enabling Dolby Processing & HDMI Encoded Passthrough..."
adb -s $DEVICE shell settings put system support_dolby 1
adb -s $DEVICE shell settings put global encoded_surround_output 0

echo "[7/7] Launching Sound Mode UI on TV Screen..."
adb -s $DEVICE shell am start -n com.droidlogic.tv.soundeffectsettings/.SoundModeActivity

echo "=========================================================="
echo "      SUCCESS: All Audio Enhancements Activated!         "
echo "=========================================================="
