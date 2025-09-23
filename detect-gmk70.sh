#!/bin/bash

# GMK70 Keyboard Detection Script
# Detects the specific vendor/product ID of your GMK70 keyboard

echo "🔍 Detecting GMK70 Keyboard..."
echo "================================"

# Get all USB input devices
system_profiler SPUSBDataType | grep -A 10 -B 5 -i "keyboard\|gmk\|zuoya\|gaming"

echo ""
echo "📋 All Connected Keyboards:"
echo "=========================="

# List all keyboards with their identifiers
ioreg -p IOUSB -w0 | sed 's/[[:space:]]*|/ /g' | \
grep -i "keyboard\|input" -A 3 -B 1 | \
grep -E "(class|idVendor|idProduct|Product)" | \
sed 's/.*= //g' | \
sed 's/"//g' | \
paste - - - -

echo ""
echo "🎯 To configure only your GMK70:"
echo "1. Plug in your GMK70 keyboard"
echo "2. Run this script again to see the vendor_id and product_id"
echo "3. Update the karabiner-gmk70.json file with the correct IDs"

echo ""
echo "💡 Pro tip: Look for entries with 'Gaming' or unusual vendor names"
echo "   Your GMK70 will likely have a vendor_id like 1155 or similar"