# Red App Icon Setup

Your app is now configured to use red as the primary color. To complete the setup with a red app icon, follow these options:

## Option 1: Quick Setup - Use Online Icon Generator (Recommended)

1. Go to [appicon.co](https://appicon.co) or [makeappicon.com](https://makeappicon.com)
2. Create a simple red icon:
   - Use a red background (#FF3B30 - iOS red)
   - Add a white arrow icon or "Returns" text
   - Or use a simple red gradient
3. Download the generated icon set
4. In Xcode:
   - Select `DoorDashReturnChecker/Assets.xcassets/AppIcon`
   - Drag and drop the generated icons into the appropriate slots
   - Xcode will automatically place them in the correct sizes

## Option 2: Use Figma/Sketch/Design Tool

1. Create a 1024x1024px icon with:
   - Background: Red (#FF3B30)
   - Icon: White arrow pointing left (return symbol)
   - Or text: "Returns" in white
2. Export as PNG
3. Drag into Xcode's AppIcon asset slot

## Option 3: Quick Python Script to Generate Red Icon

Save this as `generate_icon.py` and run it:

```python
from PIL import Image, ImageDraw, ImageFont
import os

# Create a 1024x1024 red icon
size = 1024
img = Image.new('RGB', (size, size), color='#FF3B30')

# Add white text "R" in center
draw = ImageDraw.Draw(img)
try:
    font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 600)
except:
    font = ImageFont.load_default()

text = "R"
bbox = draw.textbbox((0, 0), text, font=font)
text_width = bbox[2] - bbox[0]
text_height = bbox[3] - bbox[1]
position = ((size - text_width) // 2, (size - text_height) // 2 - 50)

draw.text(position, text, fill='white', font=font)

# Save
output_path = 'ReturnsIcon.png'
img.save(output_path)
print(f"Icon saved to {output_path}")
print("Drag this file into Xcode > Assets.xcassets > AppIcon")
```

Run with: `pip install pillow && python generate_icon.py`

## Option 4: Use SF Symbols (Temporary)

For quick testing, you can use an SF Symbol as the icon:
1. The app is already using red color scheme
2. In Xcode, you can temporarily set an SF Symbol as the app icon for simulator testing

## Current Color Scheme

The app now uses red throughout:
- ✅ Primary buttons: Red
- ✅ Accent icons: Red
- ✅ Welcome screen: Red theme
- ✅ Camera UI: Red highlights
- ✅ Analysis screen: Red progress indicators
- ⏳ App icon: Awaiting your design (see options above)

## Recommended Icon Design

For a professional look, consider:
- **Simple**: Red background with white arrow symbol (←)
- **Bold**: Solid red with "R" in white
- **Gradient**: Red gradient (#FF3B30 to #FF6B6B)
- **Minimal**: Red circle with white return arrow icon
