#!/bin/bash
# Enhanced file picker with better file discovery
selected=$(fd --type f . --hidden ~/ | fuzzel --dmenu --prompt "Files: ")

if [ -n "$selected" ]; then
    xdg-open "$selected" &
    # The & runs xdg-open in background so script doesn't wait
fi
