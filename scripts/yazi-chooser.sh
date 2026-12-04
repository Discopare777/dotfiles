#!/bin/bash

# 1. Remove the literal '%s' that the config file is accidentally passing
if [ "$1" = "%s" ]; then
    shift
fi

save="$3"
suggested_path="$4"
out_file="$5"

# 2. Launch Yazi
st -c YaziChooser -e yazi --chooser-file="$out_file"

# 3. If you press 'q' without selecting anything, silently cancel the download
if [ ! -s "$out_file" ]; then
    exit 1
fi

# 4. Read what you selected
selection=$(head -n 1 "$out_file")

# 5. If this is a save operation and you selected a folder...
if [ "$save" = "1" ]; then
    if [ -d "$selection" ]; then
        # Append the zip/file name to the folder path!
        filename=$(basename "$suggested_path")
        echo "$selection/$filename" > "$out_file"
    fi
fi
