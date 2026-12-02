# Ai agent Al-kutbay

# Install / run notes

## Install release APK via USB (simpler)

⚠️ **Debug ↔ release switching always needs an uninstall first.**
Release builds are signed with `android/key.properties` keystore; `flutter run`
installs use the debug key. Updating one with the other fails with
`INSTALL_FAILED_UPDATE_INCOMPATIBLE`. Fix:

```bash
adb uninstall com.carlier.ai_agent_al_kutbay
# then install the other build
```

(Uninstalling wipes app data.)

Split APKs by ABI:

- `app-arm64-v8a-release.apk` — modern phones (use this)
- `app-armeabi-v7a-release.apk` — old 32-bit devices
- `app-x86_64-release.apk` — x86_64 emulators

`flutter build apk` output installs directly with `adb install` — no bundletool needed.

```bash
# Build the split APKs
flutter build apk --release --split-per-abi

# Install the arm64 one (right choice for any modern phone)
adb install build/app/outputs/flutter-apk/app-arm64-v8a-release.apk

# Or to reinstall over an existing install, keeping app data
adb install -r build/app/outputs/flutter-apk/app-arm64-v8a-release.apk
```



## Install release AAB via USB

An `.aab` cannot be installed directly with `adb install` — it must be converted
to device-specific APKs with `bundletool` first. For testing on your own phone,
the APK route above is equivalent and simpler.

### One-time setup

```bash
# Download bundletool.jar from https://github.com/google/bundletool/releases
# and put it somewhere like ~/tools/bundletool.jar
```

### Build the AAB

```bash
flutter build appbundle --release
```

### Install the AAB on the connected device

```bash
# 1. Build APKs targeted at the connected device (RFCR50LFHRM)
java -jar ~/tools/bundletool.jar build-apks \
  --bundle=build/app/outputs/bundle/release/app-release.aab \
  --output=/tmp/app-release.apks \
  --connected-device

# 2. Install them
java -jar ~/tools/bundletool.jar install-apks --apks=/tmp/app-release.apks
```

### Uninstall the release build

```bash
adb uninstall com.carlier.ai_agent_al_kutbay
```

## Useful checks

```bash
# Verify the installed version
adb shell dumpsys package com.carlier.ai_agent_al_kutbay | grep versionName

# List connected devices
flutter devices
```
