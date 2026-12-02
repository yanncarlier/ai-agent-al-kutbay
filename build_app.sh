#!/bin/bash
# build_app.sh
# Simple build script for the Flutter Android app.

# App metadata used for output naming and release tagging.
APP_NAME="ai_agent_al-kutbay"
# VERSION="3.3.0"
# BUILD_NUMBER="4"
VERSION="4.2.0"
BUILD_NUMBER="13"

# Output directories for build artifacts.
APPBUNDLE_OUTPUT_DIR="build/app/outputs/bundle/release"
APK_OUTPUT_DIR="build/app/outputs/flutter-apk"

echo "Building $APP_NAME version $VERSION..."

# Clean any previous build outputs and resolve dependencies.
flutter clean
flutter pub get

# Build the Android App Bundle in release mode.
# --dart-define-from-file injects secrets from .env at compile time
# (the .env file is NOT bundled into the app).
flutter build appbundle --release --dart-define-from-file=.env
# If you need explicit versioning in the build step, uncomment the following line:
# flutter build appbundle --release --build-name=$VERSION --build-number=$BUILD_NUMBER

# Rename the generated AAB to include app name, version and build number.
mv "$APPBUNDLE_OUTPUT_DIR/app-release.aab" "$APPBUNDLE_OUTPUT_DIR/${APP_NAME}_${VERSION}_${BUILD_NUMBER}.aab"
echo "Build complete: $APPBUNDLE_OUTPUT_DIR/${APP_NAME}_${VERSION}_${BUILD_NUMBER}.aab"

# Build a debug APK for side-loading or quick testing.
# flutter build apk --debug --dart-define-from-file=.env --build-name=$VERSION --build-number=$BUILD_NUMBER

# Build a release APK with versioning. Uncomment the line below if you want to specify version and build number directly in the build command. Otherwise, it will use the default values from pubspec.yaml.
#flutter build apk --release --split-per-abi --dart-define-from-file=.env --build-name=$VERSION --build-number=$BUILD_NUMBER

# If you want to specify the version and build number directly in the build command, you can uncomment the line above. Otherwise, it will use the default values from pubspec.yaml. 
# flutter build apk --release --split-per-abi --build-name=3.0.0 --build-number=1 

# Rename the generated APK to include app name, version and build number.
# mv "$APK_OUTPUT_DIR/app-debug.apk" "$APK_OUTPUT_DIR/${APP_NAME}_${VERSION}_${BUILD_NUMBER}.apk"
# echo "Build complete: $APK_OUTPUT_DIR/${APP_NAME}_${VERSION}_${BUILD_NUMBER}.apk"

# Create and push a Git tag for the release.
git tag -a ${APP_NAME}_${VERSION}_${BUILD_NUMBER} -m "Release version ${APP_NAME}_${VERSION}_${BUILD_NUMBER}"
git push origin ${APP_NAME}_${VERSION}_${BUILD_NUMBER}

# Create a GitHub release containing the generated APK.
# gh release create ${APP_NAME}_${VERSION}_${BUILD_NUMBER} $APK_OUTPUT_DIR/${APP_NAME}_${VERSION}_${BUILD_NUMBER}.apk --title "Release ${APP_NAME}_${VERSION}_${BUILD_NUMBER}" --notes "Initial release of the app."
