# iOS App Icon Setup for CyberCoffee

## Required Icon Sizes

Based on your CyberCoffee icon image, you need to create the following PNG files:

### iPhone Icons
- `Icon-20@2x.png` - 40x40 pixels (20pt @2x)
- `Icon-20@3x.png` - 60x60 pixels (20pt @3x)
- `Icon-29@2x.png` - 58x58 pixels (29pt @2x)
- `Icon-29@3x.png` - 87x87 pixels (29pt @3x)
- `Icon-40@2x.png` - 80x80 pixels (40pt @2x)
- `Icon-40@3x.png` - 120x120 pixels (40pt @3x)
- `Icon-60@2x.png` - 120x120 pixels (60pt @2x)
- `Icon-60@3x.png` - 180x180 pixels (60pt @3x)

### iPad Icons
- `Icon-76.png` - 76x76 pixels (76pt @1x)
- `Icon-76@2x.png` - 152x152 pixels (76pt @2x)
- `Icon-83.5@2x.png` - 167x167 pixels (83.5pt @2x)
- `Icon-167.png` - 167x167 pixels (167pt @1x)
- `Icon-167@2x.png` - 334x334 pixels (167pt @2x)

### App Store Icon
- `Icon-1024.png` - 1024x1024 pixels (1024pt @1x)

## How to Generate Icons

### Option 1: Using Online Tools
1. Go to [App Icon Generator](https://appicon.co/) or [MakeAppIcon](https://makeappicon.com/)
2. Upload your CyberCoffee icon image (should be at least 1024x1024 pixels)
3. Download the generated icon pack
4. Place the PNG files in this directory

### Option 2: Using Image Editing Software
1. Open your CyberCoffee icon in Photoshop, GIMP, or similar
2. Export/save as PNG at each required size
3. Ensure the background is transparent or matches your app's theme
4. Place the PNG files in this directory

### Option 3: Using Command Line (if you have ImageMagick)
```bash
# Install ImageMagick first: brew install imagemagick
# Then run these commands from the AppIcon.appiconset directory:

# iPhone icons
convert your-icon.png -resize 40x40 Icon-20@2x.png
convert your-icon.png -resize 60x60 Icon-20@3x.png
convert your-icon.png -resize 58x58 Icon-29@2x.png
convert your-icon.png -resize 87x87 Icon-29@3x.png
convert your-icon.png -resize 80x80 Icon-40@2x.png
convert your-icon.png -resize 120x120 Icon-40@3x.png
convert your-icon.png -resize 120x120 Icon-60@2x.png
convert your-icon.png -resize 180x180 Icon-60@3x.png

# iPad icons
convert your-icon.png -resize 76x76 Icon-76.png
convert your-icon.png -resize 152x152 Icon-76@2x.png
convert your-icon.png -resize 167x167 Icon-83.5@2x.png
convert your-icon.png -resize 167x167 Icon-167.png
convert your-icon.png -resize 334x334 Icon-167@2x.png

# App Store icon
convert your-icon.png -resize 1024x1024 Icon-1024.png
```

## Icon Requirements
- **Format**: PNG with transparency support
- **Color Space**: sRGB
- **Background**: Should be transparent or solid color
- **No Alpha Channel**: For the main app icon (iOS will add the rounded corners automatically)
- **Quality**: High quality, no compression artifacts

## Testing
After placing all icon files:
1. Clean and rebuild your Xcode project
2. Run on different devices/simulators to verify icons display correctly
3. Check that all sizes are properly recognized by Xcode

## Notes
- The @2x and @3x suffixes indicate the scale factor for Retina displays
- iOS automatically applies rounded corners and shadows to your icons
- Make sure your icon design works well at small sizes (20pt and 29pt)
- The 1024x1024 icon is used for the App Store and should be your highest quality version
