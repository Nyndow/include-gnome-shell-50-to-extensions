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

    if jq -e '."shell-version" | index("50")' "$metadata" > /dev/null 2>&1; then
        echo "OK:   $(basename "$ext_dir"): already supports GNOME 50"
    else
        tmp=$(mktemp)
        jq '."shell-version" += ["50"]' "$metadata" > "$tmp" && mv "$tmp" "$metadata"
        echo "EDIT: $(basename "$ext_dir"): added GNOME 50 support"
    fi
done

echo ""
echo "Done. All metadata.json files have been updated."
echo "Changes are saved on disk but will only take effect after GNOME Shell reloads."
echo "This happens on logout, reboot, or session restart."
echo ""
read -p "Press Enter to log out now and apply changes, or Ctrl+C to do it later... "
gnome-session-quit --logout --no-prompt