#!/usr/bin/env python3
"""Generate a red app icon for the Returns app."""

from PIL import Image, ImageDraw, ImageFont
import os

def create_red_icon():
    # Create a 1024x1024 red icon
    size = 1024
    # iOS red color: #FF3B30
    red_color = (255, 59, 48)

    # Create base image with red background
    img = Image.new('RGB', (size, size), color=red_color)
    draw = ImageDraw.Draw(img)

    # Add white "R" letter in center
    try:
        # Try to use system font
        font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 600)
    except:
        try:
            # Fallback to SF Pro
            font = ImageFont.truetype("/System/Library/Fonts/SFNSText.ttf", 600)
        except:
            print("Warning: Could not load custom font, using default")
            font = ImageFont.load_default()

    # Draw the "R" for Returns
    text = "R"

    # Get text bounding box for centering
    bbox = draw.textbbox((0, 0), text, font=font)
    text_width = bbox[2] - bbox[0]
    text_height = bbox[3] - bbox[1]

    # Calculate position to center text
    x = (size - text_width) // 2
    y = (size - text_height) // 2 - 50  # Slightly adjust upward

    # Draw white text
    draw.text((x, y), text, fill='white', font=font)

    # Save the icon
    output_path = os.path.join(os.path.dirname(__file__), 'ReturnsIcon_1024.png')
    img.save(output_path, 'PNG')

    print(f"✅ App icon created: {output_path}")
    print(f"📱 Size: {size}x{size}px")
    print(f"🔴 Color: RGB{red_color}")
    print("\nNext steps:")
    print("1. Open DoorDashReturnChecker.xcodeproj in Xcode")
    print("2. Navigate to Assets.xcassets > AppIcon")
    print("3. Drag ReturnsIcon_1024.png into the 1024x1024 slot")
    print("4. Xcode will handle the rest!")

    return output_path

if __name__ == "__main__":
    try:
        create_red_icon()
    except Exception as e:
        print(f"❌ Error: {e}")
        print("\nTrying simplified version without text...")

        # Fallback: simple red square
        size = 1024
        red_color = (255, 59, 48)
        img = Image.new('RGB', (size, size), color=red_color)
        output_path = os.path.join(os.path.dirname(__file__), 'ReturnsIcon_1024.png')
        img.save(output_path, 'PNG')
        print(f"✅ Simple red icon created: {output_path}")
