#!/bin/bash

# GMK70 Keyboard Setup Script
# This script installs and configures optimized keyboard mappings

set -e

echo "🚀 Setting up GMK70 Optimized Keyboard Mappings"
echo "=============================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo -e "${RED}Error: This script is designed for macOS only${NC}"
    exit 1
fi

# Function to check if Karabiner-Elements is installed
check_karabiner() {
    if [ -d "/Applications/Karabiner-Elements.app" ]; then
        echo -e "${GREEN}✓ Karabiner-Elements is installed${NC}"
        return 0
    else
        echo -e "${YELLOW}⚠ Karabiner-Elements not found${NC}"
        return 1
    fi
}

# Function to install Karabiner-Elements
install_karabiner() {
    echo -e "${YELLOW}Installing Karabiner-Elements...${NC}"
    
    if command -v brew >/dev/null 2>&1; then
        echo "Installing via Homebrew..."
        brew install --cask karabiner-elements
    else
        echo "Homebrew not found. Please install Karabiner-Elements manually:"
        echo "Download from: https://karabiner-elements.pqrs.org/"
        echo "Then run this script again."
        exit 1
    fi
}

# Function to backup existing Karabiner config
backup_config() {
    BACKUP_DIR="$HOME/.config/karabiner/backup_$(date +%Y%m%d_%H%M%S)"
    if [ -d "$HOME/.config/karabiner" ]; then
        echo -e "${YELLOW}Backing up existing Karabiner config to: $BACKUP_DIR${NC}"
        mkdir -p "$BACKUP_DIR"
        cp -r "$HOME/.config/karabiner/"* "$BACKUP_DIR/" 2>/dev/null || true
    fi
}

# Function to setup Karabiner config
setup_karabiner_config() {
    echo -e "${YELLOW}Setting up Karabiner configuration...${NC}"
    
    # Create config directory
    mkdir -p "$HOME/.config/karabiner/assets/complex_modifications"
    
    # Copy our configuration
    cp "$(dirname "$0")/karabiner-gmk70.json" "$HOME/.config/karabiner/assets/complex_modifications/"
    
    echo -e "${GREEN}✓ Configuration file copied${NC}"
}

# Function to create mouse positioning script
create_mouse_script() {
    echo -e "${YELLOW}Creating mouse positioning script...${NC}"
    
    cat > "$HOME/.config/karabiner/mouse-positions.py" << 'EOF'
#!/usr/bin/env python3
import sys
import subprocess
import json

def get_screen_size():
    """Get the screen resolution"""
    result = subprocess.run(['system_profiler', 'SPDisplaysDataType', '-json'], 
                          capture_output=True, text=True)
    data = json.loads(result.stdout)
    
    displays = data['SPDisplaysDataType'][0]['spdisplays_ndrvs']
    for display in displays:
        if 'spdisplays_main' in display:
            resolution = display['_spdisplays_resolution']
            width, height = map(int, resolution.split(' x '))
            return width, height
    
    # Fallback
    return 1920, 1080

def move_mouse_to_position(position):
    """Move mouse to specific screen position (1-9)"""
    width, height = get_screen_size()
    
    positions = {
        1: (width * 0.16, height * 0.16),  # Top-left
        2: (width * 0.5, height * 0.16),   # Top-center  
        3: (width * 0.84, height * 0.16),  # Top-right
        4: (width * 0.16, height * 0.5),   # Center-left
        5: (width * 0.5, height * 0.5),    # Center
        6: (width * 0.84, height * 0.5),   # Center-right
        7: (width * 0.16, height * 0.84),  # Bottom-left
        8: (width * 0.5, height * 0.84),   # Bottom-center
        9: (width * 0.84, height * 0.84),  # Bottom-right
    }
    
    if position in positions:
        x, y = positions[position]
        subprocess.run(['osascript', '-e', f'tell application "System Events" to set the position of the mouse to {{{int(x)}, {int(y)}}}'])

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python3 mouse-positions.py <position_1-9>")
        sys.exit(1)
    
    try:
        position = int(sys.argv[1])
        if 1 <= position <= 9:
            move_mouse_to_position(position)
        else:
            print("Position must be between 1 and 9")
    except ValueError:
        print("Invalid position number")
EOF
    
    chmod +x "$HOME/.config/karabiner/mouse-positions.py"
    echo -e "${GREEN}✓ Mouse positioning script created${NC}"
}

# Function to setup hidutil mappings (fallback)
setup_hidutil() {
    echo -e "${YELLOW}Setting up hidutil mappings as fallback...${NC}"
    
    cat > "$HOME/.config/karabiner/hidutil-gmk70.sh" << 'EOF'
#!/bin/bash
# Basic key remapping using hidutil (macOS built-in)

# Caps Lock -> Escape
hidutil property --set '{"UserKeyMapping":[
    {
        "HIDKeyboardModifierMappingSrc": 0x700000039,
        "HIDKeyboardModifierMappingDst": 0x700000029
    }
]}'

echo "Basic key remapping applied (Caps Lock -> Escape)"
echo "For advanced features, please install Karabiner-Elements"
EOF
    
    chmod +x "$HOME/.config/karabiner/hidutil-gmk70.sh"
}

# Main execution
main() {
    echo "Step 1: Checking for Karabiner-Elements..."
    if ! check_karabiner; then
        read -p "Would you like to install Karabiner-Elements? (y/n): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            install_karabiner
        else
            echo -e "${YELLOW}Setting up basic mappings with hidutil...${NC}"
            setup_hidutil
            echo -e "${GREEN}✓ Basic setup complete${NC}"
            echo "Run: ~/.config/karabiner/hidutil-gmk70.sh to apply basic mappings"
            exit 0
        fi
    fi
    
    echo "Step 2: Backing up existing configuration..."
    backup_config
    
    echo "Step 3: Setting up Karabiner configuration..."
    setup_karabiner_config
    
    echo "Step 4: Creating mouse positioning script..."
    create_mouse_script
    
    echo -e "${GREEN}🎉 Setup complete!${NC}"
    echo ""
    echo "Next steps:"
    echo "1. Open Karabiner-Elements"
    echo "2. Go to Complex Modifications tab"
    echo "3. Click 'Add rule' and select 'GMK70 Optimized Layout'"
    echo "4. Enable the rules you want to use"
    echo ""
    echo "Key mappings:"
    echo "• Caps Lock → Escape"
    echo "• Right Alt + hjkl → Arrow keys (vim navigation)"
    echo "• Right Alt + w/b → Word forward/back"
    echo "• Right Alt + y/p → Copy/Paste"
    echo "• Right Ctrl + hjkl → Mouse movement"
    echo "• Right Ctrl + f/g → Left/Right click"
    echo "• Right Ctrl + s/w → Scroll down/up"
}

# Run main function
main "$@"