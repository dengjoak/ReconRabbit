#!/bin/bash

echo "🔍 CyberCoffee App Icon Verification"
echo "====================================="

# Check if all required icon files exist
echo "📱 Checking icon files..."
required_icons=("29.png" "40.png" "57.png" "58.png" "60.png" "80.png" "87.png" "114.png" "120.png" "180.png" "1024.png")

for icon in "${required_icons[@]}"; do
    if [ -f "$icon" ]; then
        echo "✅ $icon - Found"
    else
        echo "❌ $icon - Missing"
    fi
done

echo ""
echo "📏 Checking icon dimensions..."

# Check dimensions of key icons
if command -v sips &> /dev/null; then
    echo "📐 Icon dimensions:"
    for icon in "29.png" "60.png" "120.png" "180.png" "1024.png"; do
        if [ -f "$icon" ]; then
            dimensions=$(sips -g pixelWidth -g pixelHeight "$icon" 2>/dev/null | grep -E "(pixelWidth|pixelHeight)" | awk '{print $2}' | tr '\n' 'x' | sed 's/x$//')
            echo "   $icon: ${dimensions}px"
        fi
    done
else
    echo "ℹ️  sips command not available - cannot check dimensions"
fi

echo ""
echo "🎯 Next Steps:"
echo "1. Open Xcode project"
echo "2. Clean build folder (Product → Clean Build Folder)"
echo "3. Build and run the app"
echo "4. Check that the app icon appears on the home screen"
echo ""
echo "💡 If icons don't appear:"
echo "   - Ensure Contents.json is properly configured"
echo "   - Check that ASSETCATALOG_COMPILER_APPICON_NAME = AppIcon in project settings"
echo "   - Verify all icon files are in the AppIcon.appiconset folder"
