#!/bin/bash
# Generates android/ folder and adds permissions (run once; safe to re-run)
set -e
[ -d android ] || flutter create --org com.gpscamerapro --project-name gps_camera_pro .
rm -rf test
M=android/app/src/main/AndroidManifest.xml
if ! grep -q "ACCESS_FINE_LOCATION" $M; then
  sed -i 's|<application|<uses-permission android:name="android.permission.CAMERA"/>\n    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>\n    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>\n    <uses-permission android:name="android.permission.INTERNET"/>\n    <application|' $M
  sed -i 's|android:label="[^"]*"|android:label="GPS Camera Pro"|' $M
fi
