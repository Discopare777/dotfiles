#!/usr/bin/env bash

export PATH="$HOME/.local/bin:$PATH"

FOLDER="$HOME/Pictures/Wallpapers"
CACHE_DIR="$HOME/.cache/wall_thumbs"
mkdir -p "$CACHE_DIR"

apply_wallpaper() {
    local WALL_PATH="$1"
    local THEME="$2"
    
    # Ensure path is valid and clean
    [ ! -f "$WALL_PATH" ] && exit 0

    feh --bg-fill "$WALL_PATH" &

    local filename thumb
    filename=$(basename "$WALL_PATH")
    thumb="$CACHE_DIR/${filename}.jpg"
    
    if [ ! -f "$thumb" ]; then
        convert -define jpeg:size=640x360 "$WALL_PATH" \
            -thumbnail 320x180^ -gravity center -extent 320x180 \
            -alpha remove -quality 85 "$thumb"
    fi

    # Pywal Routing: Automatically detects if you picked a backend or a theme
    case "$THEME" in
        auto|"")
            # Default Pywal extraction
            wal -n -s -b 141617 --cols16 lighten -i "$thumb"
            ;;
        colorz|haishoku|colorthief|schemer2)
            # Use specific extraction backends
            wal -n -s -b 141617 --backend "$THEME" --cols16 lighten -i "$thumb"
            ;;
        *)
            # Forcefully apply a JSON theme palette
            wal -n -s -b 141617 --theme "$THEME" -i "$thumb"
            ;;
    esac
    
    echo "$WALL_PATH" > "$HOME/.cache/wal/wal"

    for tty in /dev/pts/[0-9]*; do
        [ -w "$tty" ] && cat "$HOME/.cache/wal/sequences" > "$tty" 2>/dev/null &
    done

    [ -f "$HOME/.cache/wal/dunstrc" ] && killall dunst 2>/dev/null
    i3-msg reload >/dev/null 2>&1 &
    notify-send -u low "Wallpaper Updated" "Theme/Backend: ${THEME:-auto}" &

    ( convert "$thumb" -blur 0x4 -resize 1920x1080\! "$HOME/.cache/wal/blurred_wallpaper.jpg" 2>/dev/null ) & disown
}

# The new picker logic using themed dmenu:
if [ "$#" -eq 0 ]; then
    CHOICE=$(nsxiv -ot -a "$FOLDER"/* | head -n 1)
    
    if [ -n "$CHOICE" ]; then
        # Load the active Pywal colors into this script's variables
        [ -f "$HOME/.cache/wal/colors.sh" ] && source "$HOME/.cache/wal/colors.sh"
        
        # Use those variables to theme the dmenu popup (now with backends included)
        THEME=$(echo -e "auto\ncolorz\nhaishoku\ncolorthief\ndim\nnordic\necho\nflare\nherons" | dmenu -i -l 9 -p " Select Theme/Backend:" \
            -fn 'IosevkaTerm Nerd Font-18' \
            -nb "${color0:-#141617}" -nf "${color15:-#ffffff}" \
            -sb "${color4:-#89b4fa}" -sf "${color0:-#141617}")
        
        [ -z "$THEME" ] && THEME="auto"
        apply_wallpaper "$CHOICE" "$THEME"
    fi
else
    apply_wallpaper "$1" "${2:-auto}"
fi
