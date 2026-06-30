#!/usr/bin/env python3
"""
Background Piano Daemon
Runs in background and plays piano notes when specific keys are pressed.
"""

import subprocess
import threading
import time
from pynput import keyboard

# Piano note frequencies (Hz) - your exact layout
PIANO_NOTES = {
    # Left hand (bass)
    'q': 130.81,   # C3
    '`': 138.59,   # C#3
    'w': 146.83,   # D3
    '2': 155.56,   # D#3
    'd': 164.81,   # E3
    'c': 174.61,   # F3
    'e': 185.00,   # F#3
    'tab': 196.00, # G3
    'f': 207.65,   # G#3
    'v': 220.00,   # A3
    
    # Right hand (treble)
    'space': 261.63,  # C4 (Middle C)
    'n': 277.18,      # C#4
    'm': 293.66,      # D4
    'j': 311.13,      # D#4
    'k': 329.63,      # E4
    'o': 349.23,      # F4
    'i': 369.99,      # F#4
    'p': 392.00,      # G4
    '9': 415.30,      # G#4
    '[': 440.00,      # A4 (Concert pitch)
    '-': 466.16,      # A#4
}

# Track pressed keys to avoid repeats
pressed_keys = set()

def play_note(frequency):
    """Play a piano note using sox - fast and lightweight."""
    try:
        cmd = ['sox', '-n', '-t', 'coreaudio', 'default', 'synth', '0.2', 'sine', str(frequency), 'vol', '0.3']
        subprocess.Popen(cmd, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    except:
        pass  # Fail silently

def on_key_press(key):
    """Handle key press events."""
    try:
        # Get the key character
        if hasattr(key, 'char') and key.char:
            key_name = key.char.lower()
        else:
            # Handle special keys
            key_name = str(key).replace('Key.', '')
        
        # Avoid repeat presses
        if key_name in pressed_keys:
            return
        pressed_keys.add(key_name)
        
        # Play the corresponding piano note
        if key_name in PIANO_NOTES:
            frequency = PIANO_NOTES[key_name]
            threading.Thread(target=play_note, args=(frequency,), daemon=True).start()
            
    except:
        pass  # Ignore key handling errors

def on_key_release(key):
    """Handle key release events."""
    try:
        if hasattr(key, 'char') and key.char:
            key_name = key.char.lower()
        else:
            key_name = str(key).replace('Key.', '')
        
        pressed_keys.discard(key_name)
        
        # Exit on Ctrl+C
        if key == keyboard.Key.ctrl_l or key == keyboard.Key.ctrl_r:
            return False
            
    except:
        pass

def main():
    print("🎹 Piano Daemon starting...")
    print("Press Ctrl+C to stop")
    
    # Check if sox is available
    try:
        subprocess.run(['sox', '--version'], capture_output=True, check=True)
    except:
        print("❌ Error: sox not found. Install with: brew install sox")
        return
    
    # Start listening for key presses in background
    with keyboard.Listener(on_press=on_key_press, on_release=on_key_release) as listener:
        try:
            listener.join()
        except KeyboardInterrupt:
            print("\n🎹 Piano daemon stopped.")

if __name__ == "__main__":
    main()