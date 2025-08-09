#!/bin/bash

# CyberCoffee iOS App Icon Generator
# This script generates all required iOS icon sizes from a source image

# Check if ImageMagick is installed
if ! command -v convert &> /dev/null; then
    echo "❌ ImageMagick is not installed."
    echo "Install it with: brew install imagemagick"
    exit 1
fi

# Check if source image is provided
if [ $# -eq 0 ]; then
    echo "❌ Please provide the source image path."
    echo "Usage: ./generate-icons.sh /path/to/your/cybercoffee-icon.png"
    exit 1
fi

SOURCE_IMAGE="$1"

# Check if source image exists
if [ ! -f "$SOURCE_IMAGE" ]; then
    echo "❌ Source image not found: $SOURCE_IMAGE"
    exit 1
fi

echo "🚀 Generating iOS app icons from: $SOURCE_IMAGE"
echo ""

# Create icons directory if it doesn't exist
mkdir -p icons

# iPhone icons
echo "📱 Generating iPhone icons..."
convert "$SOURCE_IMAGE" -resize 40x40 icons/Icon-20@2x.png
convert "$SOURCE_IMAGE" -resize 60x60 icons/Icon-20@3x.png
convert "$SOURCE_IMAGE" -resize 58x58 icons/Icon-29@2x.png
convert "$SOURCE_IMAGE" -resize 87x87 icons/Icon-29@3x.png
convert "$SOURCE_IMAGE" -resize 80x80 icons/Icon-40@2x.png
convert "$SOURCE_IMAGE" -resize 120x120 icons/Icon-40@3x.png
convert "$SOURCE_IMAGE" -resize 120x120 icons/Icon-60@2x.png
convert "$SOURCE_IMAGE" -resize 180x180 icons/Icon-60@3x.png

# iPad icons
echo "📱 Generating iPad icons..."
convert "$SOURCE_IMAGE" -resize 76x76 icons/Icon-76.png
convert "$SOURCE_IMAGE" -resize 152x152 icons/Icon-76@2x.png
convert "$SOURCE_IMAGE" -resize 167x167 icons/Icon-83.5@2x.png
convert "$SOURCE_IMAGE" -resize 167x167 icons/Icon-167.png
convert "$SOURCE_IMAGE" -resize 334x334 icons/Icon-167@2x.png

# App Store icon
echo "🛍️  Generating App Store icon..."
convert "$SOURCE_IMAGE" -resize 1024x1024 icons/Icon-1024.png

echo ""
echo "✅ All icons generated successfully in the 'icons' directory!"
echo ""
echo "📋 Next steps:"
echo "1. Copy all PNG files from 'icons/' to this directory"
echo "2. Clean and rebuild your Xcode project"
echo "3. Test on different devices/simulators"
echo ""
echo "📁 Generated files:"
ls -la icons/
