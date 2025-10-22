#!/bin/bash

# Chrome Extension Packing Script
# This script packages the extension into a ZIP file

set -e

# Define directories
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_DIR="$PROJECT_ROOT/src"
BUILD_DIR="$PROJECT_ROOT/build"
EXTENSION_NAME="hello-world-extension"
ZIP_FILE="$BUILD_DIR/${EXTENSION_NAME}-$(date +%Y%m%d-%H%M%S).zip"

# Create build directory if it doesn't exist
mkdir -p "$BUILD_DIR"

echo "Packaging Chrome extension..."
echo "Source directory: $SRC_DIR"
echo "Output: $ZIP_FILE"

# Create ZIP file from src directory
cd "$SRC_DIR"
zip -r "$ZIP_FILE" . -x "*.DS_Store"

echo "✓ Extension packaged successfully!"
echo "ZIP file: $ZIP_FILE"
echo ""
echo "Next steps:"
echo "1. Open Chrome and go to chrome://extensions"
echo "2. Enable 'Developer mode' (toggle in top right)"
echo "3. Click 'Load unpacked' and select the 'src' folder"
echo "4. Or extract and load the ZIP file if needed"
