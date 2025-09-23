#!/usr/bin/env python3
"""
Detect GMK70 side key codes using keyboard monitoring
"""

import sys
try:
    from pynput import keyboard
    print("✓ pynput library available")
except ImportError:
    print("Installing pynput library...")
    import subprocess
    subprocess.check_call([sys.executable, "-m", "pip", "install", "pynput"])
    from pynput import keyboard

def on_press(key):
    try:
        if hasattr(key, 'vk') and key.vk:
            print(f"Key pressed: vk={key.vk}, char='{key.char if hasattr(key, 'char') else 'N/A'}'")
        elif hasattr(key, 'name'):
            print(f"Special key pressed: {key.name}")
        else:
            print(f"Key pressed: {key}")
    except Exception as e:
        print(f"Key press detected but couldn't parse: {e}")

def main():
    print("🎹 GMK70 Side Key Detector")
    print("=" * 40)
    print("Press your GMK70 side keys one by one.")
    print("Each key press will show its code.")
    print("Press Ctrl+C to exit.")
    print("=" * 40)
    
    with keyboard.Listener(on_press=on_press) as listener:
        try:
            listener.join()
        except KeyboardInterrupt:
            print("\n\n👋 Detection stopped.")
            return

if __name__ == "__main__":
    main()