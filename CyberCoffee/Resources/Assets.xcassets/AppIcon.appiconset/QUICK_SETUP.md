# 🚀 Quick Setup for CyberCoffee iOS Icons

## Option 1: Use the Script (Recommended)
```bash
# Make sure you're in the AppIcon.appiconset directory
cd CyberCoffee/Resources/Assets.xcassets/AppIcon.appiconset

# Install ImageMagick if you don't have it
brew install imagemagick

# Run the script with your icon image
./generate-icons.sh /path/to/your/cybercoffee-icon.png

# Copy all generated icons to this directory
cp icons/*.png ./
```

## Option 2: Manual Generation
1. **Get your CyberCoffee icon image** (should be at least 1024x1024 pixels)
2. **Use an online tool**:
   - Go to [App Icon Generator](https://appicon.co/)
   - Upload your image
   - Download the iOS icon pack
3. **Place all PNG files** in this directory

## Option 3: Use Xcode's Built-in Tool
1. Open your project in Xcode
2. Select your project in the navigator
3. Select your target
4. Go to "General" tab
5. Click on the app icon placeholder
6. Drag and drop your 1024x1024 icon
7. Xcode will automatically generate all sizes

## Required Files
Make sure you have these files in this directory:
- `Icon-20@2x.png` (40x40)
- `Icon-20@3x.png` (60x60)
- `Icon-29@2x.png` (58x58)
- `Icon-29@3x.png` (87x87)
- `Icon-40@2x.png` (80x80)
- `Icon-40@3x.png` (120x120)
- `Icon-60@2x.png` (120x120)
- `Icon-60@3x.png` (180x180)
- `Icon-76.png` (76x76)
- `Icon-76@2x.png` (152x152)
- `Icon-83.5@2x.png` (167x167)
- `Icon-167.png` (167x167)
- `Icon-167@2x.png` (334x334)
- `Icon-1024.png` (1024x1024)

## After Setup
1. **Clean your Xcode project**: Product → Clean Build Folder
2. **Build and run** on a device or simulator
3. **Verify icons** appear correctly in different contexts

## Troubleshooting
- **Icons not showing**: Make sure all PNG files are in the correct directory
- **Build errors**: Clean and rebuild your project
- **Wrong sizes**: Verify the Contents.json file matches your actual icon files
- **Quality issues**: Use a high-resolution source image (1024x1024 or larger)
