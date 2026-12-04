#!/bin/bash
MUSIC_DIR="/home/kurt/Music"
COVER="/tmp/current_cover.jpg"

while true; do
    clear
    CURRENT_FILE=$(mpc --format %file% current)
    if [ -n "$CURRENT_FILE" ]; then
        # Extract the cover
        ffmpeg -y -i "$MUSIC_DIR/$CURRENT_FILE" -an -vframes 1 "$COVER" > /dev/null 2>&1
        
        if [ -f "$COVER" ]; then
            # GET DIMENSIONS MANUALLY TO AVOID "SIZE MISSING"
            COLS=$(tput cols)
            LINES=$(tput lines)
            
            # Use 80% of the pane width/height for safety
            WIDTH=$((COLS - 2))
            HEIGHT=$((LINES - 2))

            kitty +kitten icat --clear --silent
            # Use explicit dimensions calculated above
            kitty +kitten icat --transfer-mode file --place "${WIDTH}x${HEIGHT}@1x1" --scale-up --silent "$COVER"
        fi
    fi
    mpc idle player > /dev/null
done
