#!/bin/bash

echo "🔍 Enhanced Keyboard Detection"
echo "============================="

echo ""
echo "Method 1: USB System Profiler"
echo "-----------------------------"
system_profiler SPUSBDataType | grep -A 15 -B 5 -i "keyboard"

echo ""
echo "Method 2: IORegistry USB Devices"
echo "-------------------------------"
ioreg -p IOUSB -l | grep -A 10 -B 5 -i "keyboard\|hid"

echo ""
echo "Method 3: All HID Devices"
echo "------------------------"
ioreg -c IOHIDDevice -l | grep -E "(Product|Manufacturer|VendorID|ProductID)" | paste - - - -

echo ""
echo "Method 4: Simple Device List"
echo "---------------------------"
ls /dev/cu.* /dev/tty.* 2>/dev/null | grep -v bluetooth

echo ""
echo "📝 Instructions:"
echo "1. Make sure your GMK70 is plugged in"
echo "2. Look for entries with unusual vendor names or gaming-related terms"
echo "3. Note the VendorID and ProductID numbers"