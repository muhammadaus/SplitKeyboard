#!/bin/bash
# Start Piano Daemon in Background

cd /Users/muhammadaushijri/Desktop/git/SplitKeyboard

# Check if already running
if pgrep -f "piano_daemon.py" > /dev/null; then
    echo "🎹 Piano daemon already running"
    exit 0
fi

# Install pynput if needed
python3 -c "import pynput" 2>/dev/null || pip3 install pynput

# Start the daemon in background
nohup python3 piano_daemon.py > /dev/null 2>&1 &

echo "🎹 Piano daemon started in background"
echo "Your keyboard is now a piano!"
echo "To stop: pkill -f piano_daemon.py"