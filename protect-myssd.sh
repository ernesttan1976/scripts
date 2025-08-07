#!/bin/bash

# ====== CONFIG ======
VOLUME_NAME="myssd"                # Change this if your SSD has a different name
SAFE_APP_DIR="CustomApps"          # Do NOT use 'Applications'

# ====== Paths ======
MOUNT_PATH="/Volumes/$VOLUME_NAME"
APP_DIR="$MOUNT_PATH/$SAFE_APP_DIR"

# ====== 1. Check mount status ======
if [ ! -d "$MOUNT_PATH" ]; then
  echo "❌ Drive $MOUNT_PATH is not mounted. Please plug in and try again."
  exit 1
fi

# ====== 2. Create safe app directory ======
mkdir -p "$APP_DIR"
echo "✅ Ensured $APP_DIR exists"

# ====== 3. Disable Spotlight indexing ======
sudo mdutil -i off "$MOUNT_PATH"
sudo mdutil -E "$MOUNT_PATH"
echo "✅ Spotlight disabled for $MOUNT_PATH"

# ====== 4. Remove quarantine attributes (cross-compatible version) ======
find "$APP_DIR" -name "*.app" -exec xattr -d com.apple.quarantine {} \; 2>/dev/null
echo "✅ Removed quarantine from apps in $APP_DIR"

# ====== 5. Optional: List current .app bundles ======
echo "📦 Current apps:"
find "$APP_DIR" -name "*.app" -maxdepth 1

# ====== 6. (Optional) Suggest symlink command ======
echo ""
echo "📎 To link an app back to /Applications:"
echo "ln -s \"$APP_DIR/YourApp.app\" /Applications/YourApp.app"
