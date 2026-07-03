#!/bin/bash

# Exit immediately if any command fails
set -e

echo "🧭 Starting StringPilot Build & Package Automation..."

# 1. Resolve dynamic paths relative to script location
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CODE_DIR="$(cd "$SCRIPT_DIR/../../Code" && pwd)"
BUILD_DIR="$SCRIPT_DIR/build"
TEMP_DMG_DIR="$BUILD_DIR/dmg_root"

echo "📂 Script directory: $SCRIPT_DIR"
echo "💻 Sibling Code directory: $CODE_DIR"
echo "🔨 Output Build directory: $BUILD_DIR"

# 2. Clean previous build artifacts
echo "🧹 Cleaning previous build workspace..."
rm -rf "$BUILD_DIR"
rm -f "$SCRIPT_DIR/StringPilot.dmg"
rm -f "$SCRIPT_DIR/StringPilot.zip"

mkdir -p "$BUILD_DIR"
mkdir -p "$TEMP_DMG_DIR"

# 3. Build & Archive Xcode project
echo "📦 Archiving LocalizerHelper Xcode project..."
xcodebuild archive \
  -project "$CODE_DIR/LocalizerHelper.xcodeproj" \
  -scheme LocalizerHelper \
  -configuration Release \
  -archivePath "$BUILD_DIR/LocalizerHelper.xcarchive" \
  -derivedDataPath "$BUILD_DIR/DerivedData" \
  QUIET=YES

# 4. Export the app bundle (.app)
echo "📤 Exporting app bundle from archive..."
xcodebuild -exportArchive \
  -archivePath "$BUILD_DIR/LocalizerHelper.xcarchive" \
  -exportPath "$BUILD_DIR/ExportedApp" \
  -exportOptionsPlist "$SCRIPT_DIR/exportOptions.plist" \
  QUIET=YES

EXPORTED_APP="$BUILD_DIR/ExportedApp/LocalizerHelper.app"
FINAL_APP_NAME="StringPilot.app"
TARGET_APP="$TEMP_DMG_DIR/$FINAL_APP_NAME"

# Copy the exported app to our temp packaging folder
cp -R "$EXPORTED_APP" "$TARGET_APP"

# 5. Apply Ad-Hoc code signing
echo "🔏 Applying local ad-hoc code signature..."
codesign --force --deep --sign - "$TARGET_APP"

# 6. Create the distribution ZIP file (unignored in git)
echo "🤐 Creating StringPilot.zip archive..."
cd "$TEMP_DMG_DIR"
ditto -c -k --sequesterRsrc --keepParent "$FINAL_APP_NAME" "$SCRIPT_DIR/StringPilot.zip"
cd "$SCRIPT_DIR"

# 7. Create the distribution DMG file (ignored in git)
echo "💿 Creating StringPilot.dmg volume..."

# Auto-install create-dmg if missing
if ! command -v create-dmg &> /dev/null; then
  echo "⚙️  create-dmg not found. Attempting auto-install via Homebrew..."
  if command -v brew &> /dev/null; then
    brew install create-dmg
    echo "✅ create-dmg installed successfully!"
  else
    echo "⚠️  Homebrew not found. Falling back to standard hdiutil."
    echo "👉 Install Homebrew first: https://brew.sh"
    USE_HDIUTIL=true
  fi
fi

if [ "${USE_HDIUTIL:-false}" = "true" ]; then
  # Fallback: plain hdiutil (no background, no custom layout)
  ln -s /Applications "$TEMP_DMG_DIR/Applications"
  hdiutil create \
    -volname "StringPilot" \
    -srcfolder "$TEMP_DMG_DIR" \
    -ov \
    -format UDZO \
    "$SCRIPT_DIR/StringPilot.dmg"
else
  echo "✨ Generating a beautifully aligned DMG with create-dmg..."

  # Build args array
  CREATE_DMG_ARGS=(
    --volname "StringPilot"
    --window-pos 200 100
    --window-size 660 380
    --icon-size 60
    --icon "$FINAL_APP_NAME" 163 180
    --app-drop-link 492 180
    --hide-extension "$FINAL_APP_NAME"
    --no-internet-enable
  )

  # Use background image if it exists next to this script
  if [ -f "$SCRIPT_DIR/dmg_background.png" ]; then
    echo "🖼️  Using custom DMG background..."
    CREATE_DMG_ARGS+=(--background "$SCRIPT_DIR/dmg_background.png")
  else
    echo "ℹ️  No dmg_background.png found — using default window background."
  fi

  create-dmg "${CREATE_DMG_ARGS[@]}" \
    "$SCRIPT_DIR/StringPilot.dmg" \
    "$TEMP_DMG_DIR"
fi

# 8. Clean up all build and temporary files
echo "🧹 Cleaning up temporary build artifacts..."
rm -rf "$BUILD_DIR"

echo "✅ Success! Generated artifacts in public App directory:"
echo "   📦 Zip: $SCRIPT_DIR/StringPilot.zip"
echo "   💿 DMG: $SCRIPT_DIR/StringPilot.dmg"
