#!/usr/bin/env python3
"""
Universal Keyboard Piano
Maps keyboard keys to piano notes using your specified layout.
"""

import subprocess
import sys
import threading
import time
from pynput import keyboard

# Piano note frequencies (Hz)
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

def play_note(frequency):
    """Play a piano note at the given frequency."""
    try:
        # Generate and play note using sox (fast)
        cmd = f'sox -n -t coreaudio default synth 0.3 sine {frequency} vol 0.5'
        subprocess.Popen(cmd.split(), stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    except Exception as e:
        print(f"Error playing note: {e}")

def on_key_press(key):
    """Handle key press events."""
    try:
        # Get the key character
        if hasattr(key, 'char') and key.char:
            key_name = key.char.lower()
        else:
            # Handle special keys
            key_name = str(key).replace('Key.', '')
        
        # Play the corresponding piano note
        if key_name in PIANO_NOTES:
            frequency = PIANO_NOTES[key_name]
            threading.Thread(target=play_note, args=(frequency,), daemon=True).start()
            print(f"Playing {key_name}: {frequency} Hz")
            
    except Exception as e:
        pass  # Ignore key handling errors

def main():
    print("🎹 Universal Keyboard Piano")
    print("=" * 40)
    print("PIANO LAYOUT:")
    print("\nLeft Hand (Bass):")
    print("q ` w 2 d c e tab f v")
    print("C3 C# D3 D# E3 F3 F# G3 G# A3")
    print("\nRight Hand (Treble):")
    print("space n m j k o i p 9 [ -")
    print("C4   C# D4 D# E4 F4 F# G4 G# A4 A#")
    print("\nPress Ctrl+C to quit")
    print("=" * 40)
    
    # Check if sox is available
    try:
        subprocess.run(['sox', '--version'], capture_output=True, check=True)
    except (subprocess.CalledProcessError, FileNotFoundError):
        print("❌ Error: sox not found. Please install sox:")
        print("  brew install sox")
        return
    
    # Start listening for key presses
    with keyboard.Listener(on_press=on_key_press) as listener:
        try:
            listener.join()
        except KeyboardInterrupt:
            print("\n🎹 Piano stopped. Goodbye!")

if __name__ == "__main__":
    main()