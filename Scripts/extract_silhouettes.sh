#!/bin/bash

# Extract silhouettes from an Omnitrix GIF
# Usage: ./extract_silhouettes.sh /path/to/omnitrix.gif

set -e

GIF_FILE="$1"

if [ -z "$GIF_FILE" ]; then
    echo "Usage: $0 <path_to_gif>"
    echo "Example: $0 ~/Downloads/omnitrix.gif"
    exit 1
fi

if [ ! -f "$GIF_FILE" ]; then
    echo "Error: File not found: $GIF_FILE"
    exit 1
fi

# Check dependencies
if ! command -v ffmpeg &> /dev/null; then
    echo "Error: ffmpeg is not installed. Install with: brew install ffmpeg"
    exit 1
fi

if ! command -v convert &> /dev/null; then
    echo "Error: ImageMagick is not installed. Install with: brew install imagemagick"
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
OUTPUT_DIR="$PROJECT_ROOT/processed_silhouettes"
TEMP_DIR="$PROJECT_ROOT/extracted_frames"

# Create directories
mkdir -p "$OUTPUT_DIR"
mkdir -p "$TEMP_DIR"

echo "🎬 Extracting frames from GIF..."
ffmpeg -i "$GIF_FILE" -vf "fps=10,scale=200:200:force_original_aspect_ratio=decrease,pad=200:200:(ow-iw)/2:(oh-ih)/2:black" "$TEMP_DIR/frame_%03d.png"

# Get list of frames
FRAMES=($(ls -1 "$TEMP_DIR"/frame_*.png | sort))
TOTAL_FRAMES=${#FRAMES[@]}

echo "📊 Found $TOTAL_FRAMES frames"

# We want 10 aliens, so sample evenly from available frames
ALIEN_COUNT=10
STEP=$((TOTAL_FRAMES / ALIEN_COUNT))

echo "🔧 Processing silhouettes..."

for i in $(seq 1 $ALIEN_COUNT); do
    FRAME_INDEX=$(((i - 1) * STEP + 1))
    if [ $FRAME_INDEX -gt $TOTAL_FRAMES ]; then
        FRAME_INDEX=$TOTAL_FRAMES
    fi
    
    INPUT_FRAME="${FRAMES[$FRAME_INDEX-1]}"
    OUTPUT_NAME=$(printf "alien_%02d.png" $i)
    OUTPUT_PATH="$OUTPUT_DIR/$OUTPUT_NAME"
    
    echo "  Processing $OUTPUT_NAME from frame $FRAME_INDEX..."
    
    # Convert to silhouette:
    # 1. Convert to grayscale
    # 2. Increase contrast
    # 3. Threshold to pure black/white
    # 4. Invert (if needed - depends on source)
    convert "$INPUT_FRAME" \
        -colorspace Gray \
        -brightness-contrast 0x30 \
        -threshold 50% \
        -negate \
        "$OUTPUT_PATH"
    
    # Create 2x and 3x versions
    convert "$OUTPUT_PATH" -resize 200x200 "$OUTPUT_DIR/${OUTPUT_NAME%.png}@2x.png"
    convert "$OUTPUT_PATH" -resize 300x300 "$OUTPUT_DIR/${OUTPUT_NAME%.png}@3x.png"
    
    # Also keep 1x at 100x100
    convert "$OUTPUT_PATH" -resize 100x100 "$OUTPUT_PATH"
done

echo ""
echo "✅ Processing complete!"
echo ""
echo "Output files are in: $OUTPUT_DIR"
echo ""
echo "Next steps:"
echo "1. Review the generated silhouettes in $OUTPUT_DIR"
echo "2. Add the PNG files to Assets.xcassets in Xcode:"
echo "   - Drag alien_01.png, alien_01@2x.png, alien_01@3x.png into alien_01.imageset"
echo "   - Repeat for aliens 2-10"
echo ""
echo "Or run: ./Scripts/import_assets.sh to automatically copy to the project"

# Cleanup temp frames
echo ""
read -p "Remove temporary extracted frames? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    rm -rf "$TEMP_DIR"
    echo "Cleaned up temporary files"
fi
