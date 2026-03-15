#!/usr/bin/env python3
from PIL import Image
import sys

def create_app_icon(input_path, output_path):
    """Resize and save image as 1024x1024 app icon"""
    try:
        # Open the image
        img = Image.open(input_path)

        # Convert to RGBA if needed
        if img.mode != 'RGBA':
            img = img.convert('RGBA')

        # Resize to 1024x1024
        img = img.resize((1024, 1024), Image.Resampling.LANCZOS)

        # Save as PNG
        img.save(output_path, 'PNG')
        print(f"✅ Created app icon: {output_path}")
        return True
    except Exception as e:
        print(f"❌ Error creating app icon: {e}")
        return False

if __name__ == "__main__":
    if len(sys.argv) != 3:
        print("Usage: python3 update_app_icon.py <input_image> <output_path>")
        sys.exit(1)

    input_path = sys.argv[1]
    output_path = sys.argv[2]

    success = create_app_icon(input_path, output_path)
    sys.exit(0 if success else 1)
