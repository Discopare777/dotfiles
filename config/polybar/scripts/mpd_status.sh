#!/usr/bin/env bash

# Get current MPD state
#!/usr/bin/env bash

# Set your maximum character limit here
MAX_LEN=45

# Get current MPD state
state=$(mpc status 2>/dev/null)
song=$(mpc current 2>/dev/null)

# Truncate song string and append "..." if it exceeds MAX_LEN
if [ -n "$song" ] && [ ${#song} -gt $MAX_LEN ]; then
    song="${song:0:$MAX_LEN}..."
fi

if echo "$state" | grep -q "playing"; then
    # Playing: Show play icon + artist - title (or fallback to filename)
    if [ -n "$song" ]; then
        echo "  $song"
    else
        echo "  Playing"
    fi
elif echo "$state" | grep -q "paused"; then
    # Paused: Show pause icon + song info
    if [ -n "$song" ]; then
        echo "  $song"
    else
        echo "  Paused"
    fi
else
    # Stopped or offline
    echo "  Stopped"
fi
