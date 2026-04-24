#!/bin/bash

EXTENSIONS_DIR="$HOME/.local/share/gnome-shell/extensions"

if [ ! -d "$EXTENSIONS_DIR" ]; then
    echo "Extensions directory not found: $EXTENSIONS_DIR"
    exit 1
fi

for ext_dir in "$EXTENSIONS_DIR"/*/; do
    metadata="$ext_dir/metadata.json"

    if [ ! -f "$metadata" ]; then
        echo "SKIP: $(basename "$ext_dir"): no metadata.json found"
        continue
    fi

    if grep -q '"50"' "$metadata"; then
        echo "OK:   $(basename "$ext_dir"): already supports GNOME 50"
    else
        # Insert "50" into the shell-version array
        sed -i 's/"shell-version": \[/"shell-version": ["50", /' "$metadata"
        echo "EDIT: $(basename "$ext_dir"): added GNOME 50 support"
    fi
done

echo ""
echo "Done."
read -p "Press Enter to restart the session and apply changes, or Ctrl+C to cancel... "
gnome-session-quit --logout --no-prompt
