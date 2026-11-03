#!/usr/bin/env bash
# Quick Launcher for Hidden Features on Mi TV Stick
DEVICE="192.168.28.12:5555"

echo "=========================================================="
echo "      Mi TV Stick - Hidden Features & Menus Launcher      "
echo "=========================================================="
echo "1) Amlogic Advanced Display (Refresh rate, Colorspace, HDR)"
echo "2) Amlogic Sound Mode (5-Band EQ, Bass Boost, Dialog Clarity)"
echo "3) Mi TV Manager (RAM Booster & Storage Cleaner)"
echo "4) Run One-Key RAM Speedup Immediately"
echo "5) Mi Media Explorer (Network DLNA / SMB Player)"
echo "6) Miracast Receiver (Wireless Display Screen Mirroring)"
echo "7) Developer Options (Direct Jump)"
echo "8) All Applications Manager (Manage System & User Apps)"
echo "9) Audio Debug Tool (Internal Xiaomi Audio Profiler)"
echo "10) Android Pie Easter Egg Game (Flying Robot)"
echo "0) Exit"
echo "=========================================================="
read -p "Select an option [0-10]: " choice

case $choice in
    1)
        echo "Opening Amlogic Display Calibration on TV..."
        adb -s $DEVICE shell am start -n com.droidlogic.tv.settings/.display.DisplayActivity
        ;;
    2)
        echo "Opening Amlogic Sound Mode & Equalizer on TV..."
        adb -s $DEVICE shell am start -n com.droidlogic.tv.soundeffectsettings/.SoundModeActivity
        ;;
    3)
        echo "Opening Mi TV Manager on TV..."
        adb -s $DEVICE shell am start -n com.xiaomi.mitv.tvmanager/.MainTvManagerActivity
        ;;
    4)
        echo "Executing One-Key RAM Speedup..."
        adb -s $DEVICE shell am start -a com.xiaomi.mitv.tvmanager.action.ONE_KEY_SPEEDUP
        ;;
    5)
        echo "Opening Mi Media Explorer on TV..."
        adb -s $DEVICE shell am start -n com.xiaomi.mitv.mediaexplorer/.NewScraperMainEntryActivity
        ;;
    6)
        echo "Launching Miracast Screen Mirroring Receiver..."
        adb -s $DEVICE shell am start -a com.xiaomi.mitv.MIRACAST
        ;;
    7)
        echo "Opening Developer Options on TV..."
        adb -s $DEVICE shell am start -n com.android.tv.settings/.system.development.DevelopmentActivity
        ;;
    8)
        echo "Opening All Apps Manager on TV..."
        adb -s $DEVICE shell am start -n com.android.tv.settings/.device.apps.AllAppsActivity
        ;;
    9)
        echo "Opening Audio Debug Tool on TV..."
        adb -s $DEVICE shell am start -n com.xiaomi.android.TV.audio/.MainActivity
        ;;
    10)
        echo "Launching Easter Egg Mini Game on TV..."
        adb -s $DEVICE shell am start -n com.android.systemui/.egg.MLandActivity
        ;;
    0)
        echo "Exiting."
        exit 0
        ;;
    *)
        echo "Invalid selection."
        ;;
esac
