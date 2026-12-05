#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
APP_NAME="Gemini，启动！.app"
APP_DIR="$PROJECT_DIR/$APP_NAME"
CONTENTS="$APP_DIR/Contents"
MACOS_DIR="$CONTENTS/MacOS"
RES_DIR="$CONTENTS/Resources"

echo "🔨 Building $APP_NAME ..."
rm -rf "$APP_DIR"
mkdir -p "$MACOS_DIR" "$RES_DIR/web" "$RES_DIR/assets"

# 1. Compile native Swift launcher
swiftc -O \
  -framework AppKit \
  -framework WebKit \
  "$PROJECT_DIR/macos/main.swift" \
  -o "$MACOS_DIR/GeminiLauncher"

# 2. Copy web & required assets (exclude the raw mp4 to keep app ultra-light!)
cp "$PROJECT_DIR/web/index.html" "$RES_DIR/web/index.html"
cp "$PROJECT_DIR/assets/celestial_gate_closed.jpg" "$RES_DIR/assets/"
cp "$PROJECT_DIR/assets/celestial_gate_open.jpg" "$RES_DIR/assets/"
cp "$PROJECT_DIR/assets/celestial_gate_day_closed.jpg" "$RES_DIR/assets/"
cp "$PROJECT_DIR/assets/celestial_gate_day_open.jpg" "$RES_DIR/assets/"
cp "$PROJECT_DIR/assets/bgm_day.mp3" "$RES_DIR/assets/"
cp "$PROJECT_DIR/assets/bgm_gate.mp3" "$RES_DIR/assets/"
cp "$PROJECT_DIR/assets/sfx_door_open.mp3" "$RES_DIR/assets/"
cp "$PROJECT_DIR/assets/极其极其极其可爱gemini.png" "$RES_DIR/assets/"

# 3. Use custom Gemini cat-girl Genshin-style icon (fallback to Antigravity icon)
if [ -f "$PROJECT_DIR/assets/AppIcon.icns" ]; then
  cp "$PROJECT_DIR/assets/AppIcon.icns" "$RES_DIR/AppIcon.icns"
elif [ -f "/Applications/Antigravity.app/Contents/Resources/icon.icns" ]; then
  cp "/Applications/Antigravity.app/Contents/Resources/icon.icns" "$RES_DIR/AppIcon.icns"
fi

# 4. Write Info.plist
cat > "$CONTENTS/Info.plist" << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleName</key>
  <string>Gemini，启动！</string>
  <key>CFBundleDisplayName</key>
  <string>Gemini，启动！</string>
  <key>CFBundleIdentifier</key>
  <string>com.hao.gemini.genshin.launcher</string>
  <key>CFBundleVersion</key>
  <string>1.0.0</string>
  <key>CFBundleShortVersionString</key>
  <string>1.0.0</string>
  <key>CFBundleExecutable</key>
  <string>GeminiLauncher</string>
  <key>CFBundleIconFile</key>
  <string>AppIcon</string>
  <key>CFBundlePackageType</key>
  <string>APPL</string>
  <key>LSMinimumSystemVersion</key>
  <string>12.0</string>
  <key>NSHighResolutionCapable</key>
  <true/>
</dict>
</plist>
EOF

# 5. Ad-hoc sign locally so macOS launches cleanly
codesign --force --deep --sign - "$APP_DIR" >/dev/null 2>&1 || true

echo "✅ Built successfully: $APP_DIR"
du -sh "$APP_DIR"
