#!/bin/bash

echo "🔥 FORCE RESET GMK70 - Multiple Methods"
echo "====================================="

echo "Method 1: Aggressive Hardware Reset"
echo "-----------------------------------"
echo "1. UNPLUG keyboard completely"
echo "2. Hold down: Fn + Esc + Space + Backspace (all 4 keys together)"
echo "3. While holding, plug USB back in"
echo "4. Keep holding for 10 seconds"
echo "5. Release all keys"

echo ""
echo "Method 2: DIP Switch Reset (if available)"
echo "----------------------------------------"
echo "1. Look on the back/bottom of your GMK70"
echo "2. Find small DIP switches (tiny switches)"
echo "3. Try flipping switch 1 or 2 while unplugged"
echo "4. Plug back in and test"

echo ""
echo "Method 3: Bootloader Mode"
echo "------------------------"
echo "1. Unplug keyboard"
echo "2. Hold Fn + ` (backtick) + Esc"
echo "3. Plug in while holding"
echo "4. Hold for 5 seconds"

echo ""
echo "Method 4: Full Power Cycle"
echo "-------------------------"
echo "1. Unplug keyboard"
echo "2. Wait 30 seconds (let capacitors discharge)"
echo "3. Hold ANY key while plugging back in"
echo "4. Keep holding for 10 seconds"

echo ""
read -p "Try Method 1 first. Press Enter when done..."

echo ""
echo "Testing current state..."

# Check what's actually happening
echo "Current USB device info:"
system_profiler SPUSBDataType | grep -A 10 "GMK70"

echo ""
echo "What specific problem are you seeing?"
echo "a) Keys not working at all"
echo "b) Wrong characters being typed" 
echo "c) Function keys vs numbers problem"
echo "d) Modifier keys (Ctrl/Alt) not working"
echo "e) Keyboard not detected by computer"

read -p "Enter letter (a-e): " problem

case $problem in
    a) echo "🔧 Keys not working - try bootloader reset (Method 3)" ;;
    b) echo "🔧 Wrong chars - try DIP switch reset (Method 2)" ;;
    c) echo "🔧 Fn key issue - try Fn+F12 toggle" ;;
    d) echo "🔧 Modifier issue - try full power cycle (Method 4)" ;;
    e) echo "🔧 Not detected - check USB cable/port" ;;
    *) echo "🔧 Try all methods in order" ;;
esac