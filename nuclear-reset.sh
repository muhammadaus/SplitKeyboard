#!/bin/bash

echo "💀 NUCLEAR GMK70 RESET - SCORCHED EARTH METHOD"
echo "============================================="

echo "Step 1: COMPLETE SYSTEM PURGE"
echo "-----------------------------"

# Kill ALL keyboard processes
sudo pkill -f "keyboard"
sudo pkill -f "karabiner"
sudo pkill -f "hid"

# Nuke ALL keyboard settings
sudo rm -rf ~/.config/karabiner
sudo rm -rf ~/Library/Preferences/org.pqrs.Karabiner-Elements*
sudo rm -rf ~/Library/Application\ Support/Karabiner-Elements

# Reset ALL macOS keyboard settings
defaults delete -g AppleKeyboardUIMode 2>/dev/null || true
defaults delete -g com.apple.keyboard.fnState 2>/dev/null || true
sudo defaults delete /Library/Preferences/com.apple.keyboard.fnState 2>/dev/null || true

# Clear ALL hidutil mappings
sudo hidutil property --set '{"UserKeyMapping":[]}'

# Reset USB system
sudo kextunload -b com.apple.driver.usb.IOUSBHostFamily 2>/dev/null || true
sudo kextload -b com.apple.driver.usb.IOUSBHostFamily 2>/dev/null || true

echo ""
echo "Step 2: PHYSICAL KEYBOARD RESET"
echo "------------------------------"
echo "DO THIS EXACTLY:"
echo ""
echo "1. UNPLUG the GMK70 NOW"
echo "2. Wait 10 seconds"
echo "3. Hold down: Esc + Space + Backspace + Delete (ALL 4 KEYS)"
echo "4. While holding ALL 4, plug USB back in"
echo "5. Keep holding for 20 seconds"
echo "6. Release all keys"
echo "7. Unplug again"
echo "8. Wait 5 seconds"  
echo "9. Plug back in"

echo ""
echo "Step 3: ALTERNATIVE PHYSICAL RESET"
echo "--------------------------------"
echo "If above fails:"
echo "1. Flip keyboard upside down"
echo "2. Look for RESET button or DIP switches"
echo "3. If found, press RESET while unplugged"
echo "4. Or flip DIP switch 1 and 2"
echo "5. Plug back in"

echo ""
echo "Step 4: FIRMWARE RESET (LAST RESORT)"
echo "-----------------------------------"
echo "1. Unplug keyboard"
echo "2. Hold Fn + Esc + R + T (bootloader mode)"
echo "3. Plug in while holding"
echo "4. Hold 30 seconds"
echo "5. Should enter reset mode"

echo ""
read -p "Press Enter after trying physical reset..."

echo "Testing..."
echo "Press the '1' key now and tell me what happens:"