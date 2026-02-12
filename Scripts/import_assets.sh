#!/bin/bash

# Import processed silhouettes into the Xcode project
# Usage: ./import_assets.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
SOURCE_DIR="$PROJECT_ROOT/processed_silhouettes"
ASSETS_DIR="$PROJECT_ROOT/OmniWatch Watch App/Assets.xcassets"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Processed silhouettes not found at $SOURCE_DIR"
    echo "Run extract_silhouettes.sh first"
    exit 1
fi

echo "📦 Importing assets into Xcode project..."

for i in $(seq -w 1 10); do
    IMAGESET_DIR="$ASSETS_DIR/alien_${i}.imageset"
    
    if [ ! -d "$IMAGESET_DIR" ]; then
        echo "Creating $IMAGESET_DIR..."
        mkdir -p "$IMAGESET_DIR"
    fi
    
    # Copy files
    if [ -f "$SOURCE_DIR/alien_${i}.png" ]; then
        cp "$SOURCE_DIR/alien_${i}.png" "$IMAGESET_DIR/"
        echo "  ✓ alien_${i}.png"
    fi
    
    if [ -f "$SOURCE_DIR/alien_${i}@2x.png" ]; then
        cp "$SOURCE_DIR/alien_${i}@2x.png" "$IMAGESET_DIR/"
        echo "  ✓ alien_${i}@2x.png"
    fi
    
    if [ -f "$SOURCE_DIR/alien_${i}@3x.png" ]; then
        cp "$SOURCE_DIR/alien_${i}@3x.png" "$IMAGESET_DIR/"
        echo "  ✓ alien_${i}@3x.png"
    fi
done

echo ""
echo "✅ Assets imported successfully!"
echo "Open the project in Xcode to verify the assets are correctly linked."
