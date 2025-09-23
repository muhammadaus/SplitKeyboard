#!/bin/bash

echo "🔄 Resetting GMK70 Keyboard to Default Settings"
echo "=============================================="

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${YELLOW}Step 1: Removing all Karabiner custom rules...${NC}"

# Remove all complex modifications
if [ -d ~/.config/karabiner/assets/complex_modifications ]; then
    echo "Backing up existing rules..."
    mkdir -p ~/.config/karabiner/backup_$(date +%Y%m%d_%H%M%S)
    cp -r ~/.config/karabiner/assets/complex_modifications/* ~/.config/karabiner/backup_$(date +%Y%m%d_%H%M%S)/ 2>/dev/null || true
    
    echo "Removing GMK70 rules..."
    rm -f ~/.config/karabiner/assets/complex_modifications/karabiner-gmk70*.json
fi

echo -e "${YELLOW}Step 2: Clearing any hidutil mappings...${NC}"

# Reset hidutil to default (clear all mappings)
hidutil property --set '{"UserKeyMapping":[]}'

echo -e "${YELLOW}Step 3: Checking for keyboard-specific software...${NC}"

# Check for other keyboard software that might interfere
if [ -d "/Applications/Logi Options+.app" ]; then
    echo "⚠️  Found Logitech Options+ - make sure it's not affecting your GMK70"
fi

if [ -d "/Applications/SteerMouse.app" ]; then
    echo "⚠️  Found SteerMouse - check if it has keyboard settings"
fi

if [ -d "/Applications/BetterTouchTool.app" ]; then
    echo "⚠️  Found BetterTouchTool - disable any keyboard mappings"
fi

echo -e "${YELLOW}Step 4: Hardware reset instructions...${NC}"

echo ""
echo "🎹 GMK70 Hardware Reset Instructions:"
echo "===================================="
echo "1. Unplug your GMK70 keyboard"
echo "2. Hold Fn + Esc + R for 3 seconds (factory reset combination)"
echo "3. Or try: Fn + Space + B for 3 seconds (alternative reset)"
echo "4. Plug the keyboard back in"
echo "5. Test that all keys work normally"

echo ""
echo "🔧 Manual Reset Method (if above doesn't work):"
echo "1. Unplug keyboard"
echo "2. Hold down Esc key while plugging back in"
echo "3. Keep holding Esc for 5 seconds after plugging in"
echo "4. Release and test"

echo ""
echo -e "${GREEN}✅ Software cleanup complete!${NC}"
echo ""
echo "Next steps:"
echo "1. Perform hardware reset on your GMK70"
echo "2. Test that keyboard works normally"
echo "3. Run ./setup-optimized-gmk70.sh when ready for new mappings"

# Create a verification script
cat > verify-default.sh << 'EOF'
#!/bin/bash
echo "Testing GMK70 default functionality..."
echo "1. Press Caps Lock - should toggle caps"
echo "2. Press Right Alt + h - should type 'h' (no arrow)"
echo "3. Press Right Ctrl + j - should do normal Ctrl+j"
echo "4. All keys should work as labeled"
echo ""
echo "If any keys don't work as expected, try the hardware reset again."
EOF

chmod +x verify-default.sh

echo "Run ./verify-default.sh to test default functionality"