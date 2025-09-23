#!/bin/bash

# Fix GMK70 Side Keys by remapping them at hardware level
# This uses hidutil to remap the side keys before Karabiner sees them

echo "🔧 Fixing GMK70 Side Keys..."

# First, let's try to identify the exact scan codes for the side keys
# We'll remap left_control from the GMK70 device to unused F keys

# This requires the vendor/product ID of your GMK70
# Vendor: 13357 (0x3425), Product: 58513 (0xE491)

# Create a hidutil mapping that only affects the GMK70 keyboard
hidutil property --set '{
    "UserKeyMapping": [
        {
            "HIDKeyboardModifierMappingSrc": 0x7000000E0,
            "HIDKeyboardModifierMappingDst": 0x700000068,
            "HIDKeyboardModifierMappingVendorID": 13357,
            "HIDKeyboardModifierMappingProductID": 58513
        }
    ]
}'

echo "✓ Hardware remapping applied"
echo "Side keys should now send F13 instead of left_control"
echo "Run this script again to revert: hidutil property --set '{\"UserKeyMapping\":[]}'"