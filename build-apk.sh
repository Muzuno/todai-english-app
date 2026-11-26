#!/usr/bin/env bash
set -e
npm install
npx cap add android || true
npx cap copy android
cd android
chmod +x gradlew
./gradlew assembleDebug
echo "APK 输出路径: android/app/build/outputs/apk/debug/app-debug.apk"
