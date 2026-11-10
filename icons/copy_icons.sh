#!/usr/bin/env bash
#
# Copies icons from the icons/ folder to their respective platform directories:
# Android, iOS, Web, macOS, Windows, and Linux (Wayland & X11).
#
set -euo pipefail

# Always run relative to the icons directory
cd "$(dirname "$0")"

echo "Copying icons to platform folders..."

# 1. Android
if [ -d "android/res" ] && [ -d "../android/app/src/main/res" ]; then
  echo "-> Updating Android icons in android/app/src/main/res/..."
  cp -r android/res/* ../android/app/src/main/res/
  if [ -f "android/play_store_512.png" ]; then
    cp android/play_store_512.png ../android/
  fi
fi

# 2. iOS
if [ -d "ios" ] && [ -d "../ios/Runner/Assets.xcassets" ]; then
  echo "-> Updating iOS icons in ios/Runner/Assets.xcassets/AppIcon.appiconset/..."
  mkdir -p ../ios/Runner/Assets.xcassets/AppIcon.appiconset
  rm -rf ../ios/Runner/Assets.xcassets/AppIcon.appiconset/*
  cp -r ios/* ../ios/Runner/Assets.xcassets/AppIcon.appiconset/
fi

# 3. Web
if [ -d "web" ] && [ -d "../web" ]; then
  echo "-> Updating Web icons in web/ & web/icons/..."
  mkdir -p ../web/icons

  # Copy root web assets
  cp web/favicon.ico ../web/
  cp web/apple-touch-icon.png ../web/
  cp web/icon-192.png ../web/
  cp web/icon-512.png ../web/
  cp web/icon-192-maskable.png ../web/
  cp web/icon-512-maskable.png ../web/

  # Copy standard Flutter web manifest icons
  cp web/icon-192.png ../web/icons/Icon-192.png
  cp web/icon-512.png ../web/icons/Icon-512.png
  cp web/icon-192-maskable.png ../web/icons/Icon-maskable-192.png
  cp web/icon-512-maskable.png ../web/icons/Icon-maskable-512.png

  # Lowercase variants in web/icons/
  cp web/icon-192.png ../web/icons/icon-192.png
  cp web/icon-512.png ../web/icons/icon-512.png
  cp web/icon-192-maskable.png ../web/icons/icon-192-maskable.png
  cp web/icon-512-maskable.png ../web/icons/icon-512-maskable.png

  # Update web/favicon.png using convert/magick if available, else copy 192px png
  if command -v magick &>/dev/null; then
    magick web/icon-192.png -resize 32x32 ../web/favicon.png 2>/dev/null || cp web/icon-192.png ../web/favicon.png
  elif command -v convert &>/dev/null; then
    convert web/icon-192.png -resize 32x32 ../web/favicon.png 2>/dev/null || cp web/icon-192.png ../web/favicon.png
  else
    cp web/icon-192.png ../web/favicon.png
  fi
fi

# 4. macOS
if [ -d "macos" ] && [ -d "../macos/Runner/Assets.xcassets" ]; then
  echo "-> Updating macOS icons in macos/Runner/Assets.xcassets/AppIcon.appiconset/..."
  MACOS_APPICONSET="../macos/Runner/Assets.xcassets/AppIcon.appiconset"
  mkdir -p "$MACOS_APPICONSET"

  [ -f "macos/AppIcon16.png" ] && cp macos/AppIcon16.png "$MACOS_APPICONSET/app_icon_16.png"
  [ -f "macos/AppIcon32.png" ] && cp macos/AppIcon32.png "$MACOS_APPICONSET/app_icon_32.png"
  [ -f "macos/AppIcon64.png" ] && cp macos/AppIcon64.png "$MACOS_APPICONSET/app_icon_64.png"
  [ -f "macos/AppIcon128.png" ] && cp macos/AppIcon128.png "$MACOS_APPICONSET/app_icon_128.png"
  [ -f "macos/AppIcon256.png" ] && cp macos/AppIcon256.png "$MACOS_APPICONSET/app_icon_256.png"
  [ -f "macos/AppIcon512.png" ] && cp macos/AppIcon512.png "$MACOS_APPICONSET/app_icon_512.png"
  [ -f "macos/AppIcon1024.png" ] && cp macos/AppIcon1024.png "$MACOS_APPICONSET/app_icon_1024.png"
  if [ -f "macos/AppIcon.icns" ]; then
    cp macos/AppIcon.icns "$MACOS_APPICONSET/AppIcon.icns"
    cp macos/AppIcon.icns ../macos/Runner/AppIcon.icns 2>/dev/null || true
  fi
fi

# 5. Windows
if [ -d "../windows/runner/resources" ]; then
  echo "-> Updating Windows icon in windows/runner/resources/app_icon.ico..."
  WIN_RESOURCES="../windows/runner/resources"
  mkdir -p "$WIN_RESOURCES"

  # Generate multi-resolution ICO from macos/AppIcon1024.png using magick/convert if available
  ICO_CREATED=0
  if [ -f "macos/AppIcon1024.png" ]; then
    if command -v magick &>/dev/null; then
      magick macos/AppIcon1024.png -define icon:auto-resize=256,128,64,48,32,16 "$WIN_RESOURCES/app_icon.ico" 2>/dev/null && ICO_CREATED=1
    elif command -v convert &>/dev/null; then
      convert macos/AppIcon1024.png -define icon:auto-resize=256,128,64,48,32,16 "$WIN_RESOURCES/app_icon.ico" 2>/dev/null && ICO_CREATED=1
    fi
  fi

  # Fallback to web/favicon.ico if magick/convert not available or failed
  if [ "$ICO_CREATED" -eq 0 ] && [ -f "web/favicon.ico" ]; then
    cp web/favicon.ico "$WIN_RESOURCES/app_icon.ico"
  fi

  # Also copy a PNG asset for Windows runner resources
  if [ -f "macos/AppIcon256.png" ]; then
    cp macos/AppIcon256.png "$WIN_RESOURCES/app_icon.png"
  elif [ -f "macos/AppIcon1024.png" ]; then
    cp macos/AppIcon1024.png "$WIN_RESOURCES/app_icon.png"
  fi
fi

# 6. Linux (Wayland and X11)
if [ -d "../linux" ] && [ -d "macos" ]; then
  echo "-> Updating Linux icons (Wayland & X11) in linux/icons/ and linux/runner/assets/..."
  LINUX_ICONS="../linux/icons"
  LINUX_ASSETS="../linux/runner/assets"
  mkdir -p "$LINUX_ASSETS"

  # Freedesktop hicolor icon sizes
  declare -A SIZE_MAP=(
    ["16x16"]="AppIcon16.png"
    ["32x32"]="AppIcon32.png"
    ["64x64"]="AppIcon64.png"
    ["128x128"]="AppIcon128.png"
    ["256x256"]="AppIcon256.png"
    ["512x512"]="AppIcon512.png"
    ["1024x1024"]="AppIcon1024.png"
  )

  for SIZE in "${!SIZE_MAP[@]}"; do
    SRC_FILE="macos/${SIZE_MAP[$SIZE]}"
    DEST_DIR="$LINUX_ICONS/hicolor/$SIZE/apps"
    mkdir -p "$DEST_DIR"
    if [ -f "$SRC_FILE" ]; then
      cp "$SRC_FILE" "$DEST_DIR/com.example.logbook.png"
      cp "$SRC_FILE" "$DEST_DIR/logbook.png"
    fi
  done

  # Generate 48x48 icon for Linux desktops
  DIR_48="$LINUX_ICONS/hicolor/48x48/apps"
  mkdir -p "$DIR_48"
  if command -v magick &>/dev/null && [ -f "macos/AppIcon64.png" ]; then
    magick macos/AppIcon64.png -resize 48x48 "$DIR_48/com.example.logbook.png" 2>/dev/null || cp macos/AppIcon64.png "$DIR_48/com.example.logbook.png"
  elif command -v convert &>/dev/null && [ -f "macos/AppIcon64.png" ]; then
    convert macos/AppIcon64.png -resize 48x48 "$DIR_48/com.example.logbook.png" 2>/dev/null || cp macos/AppIcon64.png "$DIR_48/com.example.logbook.png"
  elif [ -f "macos/AppIcon64.png" ]; then
    cp macos/AppIcon64.png "$DIR_48/com.example.logbook.png"
  fi
  cp "$DIR_48/com.example.logbook.png" "$DIR_48/logbook.png" 2>/dev/null || true

  # Copy runner window icon (used by GTK window on X11 & Wayland fallback)
  if [ -f "macos/AppIcon256.png" ]; then
    cp macos/AppIcon256.png "$LINUX_ASSETS/app_icon.png"
    cp macos/AppIcon256.png "$LINUX_ASSETS/com.example.logbook.png"
    cp macos/AppIcon256.png "$LINUX_ASSETS/logbook.png"
    cp macos/AppIcon256.png "$LINUX_ICONS/app_icon.png"
    cp macos/AppIcon256.png "$LINUX_ICONS/com.example.logbook.png"
    cp macos/AppIcon256.png "$LINUX_ICONS/logbook.png"
  fi

  # Create or update Linux .desktop entry for Wayland/X11 desktop environments
  DESKTOP_ENTRY="[Desktop Entry]
Version=1.0
Type=Application
Name=Logbook
GenericName=DBT Logbook
Comment=Dialectical Behavior Therapy Logbook
Exec=logbook %u
Icon=com.example.logbook
Terminal=false
Categories=Utility;Healthcare;
StartupWMClass=com.example.logbook"

  echo "$DESKTOP_ENTRY" > ../linux/com.example.logbook.desktop
  echo "$DESKTOP_ENTRY" > "$LINUX_ASSETS/com.example.logbook.desktop"

  # Optional local desktop integration for current user on Linux
  if [ -d "$HOME/.local/share" ]; then
    echo "-> Installing desktop entry & icons to user's ~/.local/share for Wayland & X11..."
    mkdir -p "$HOME/.local/share/applications"
    cp ../linux/com.example.logbook.desktop "$HOME/.local/share/applications/"
    for SIZE in "${!SIZE_MAP[@]}"; do
      USER_ICON_DIR="$HOME/.local/share/icons/hicolor/$SIZE/apps"
      mkdir -p "$USER_ICON_DIR"
      [ -f "$LINUX_ICONS/hicolor/$SIZE/apps/com.example.logbook.png" ] && \
        cp "$LINUX_ICONS/hicolor/$SIZE/apps/com.example.logbook.png" "$USER_ICON_DIR/"
      [ -f "$LINUX_ICONS/hicolor/$SIZE/apps/logbook.png" ] && \
        cp "$LINUX_ICONS/hicolor/$SIZE/apps/logbook.png" "$USER_ICON_DIR/"
    done
    USER_48_DIR="$HOME/.local/share/icons/hicolor/48x48/apps"
    mkdir -p "$USER_48_DIR"
    [ -f "$DIR_48/com.example.logbook.png" ] && cp "$DIR_48/com.example.logbook.png" "$USER_48_DIR/"
    [ -f "$DIR_48/logbook.png" ] && cp "$DIR_48/logbook.png" "$USER_48_DIR/"
    if command -v gtk-update-icon-cache &>/dev/null; then
      gtk-update-icon-cache -f -t "$HOME/.local/share/icons/hicolor" 2>/dev/null || true
    fi
  fi
fi

echo "Done! All icons have been copied successfully."
