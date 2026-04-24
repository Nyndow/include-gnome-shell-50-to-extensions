# script.sh

A bash script that patches your GNOME user extensions to support GNOME Shell version 50.

## What it does

Loops through every extension in `~/.local/share/gnome-shell/extensions/`, checks if GNOME 50 is listed in `metadata.json`, and adds it if missing. At the end, it offers to log you out so the changes take effect immediately.

## Usage

```bash
chmod +x script.sh
./script.sh
```

## Output

Each extension will be reported with one of the following statuses:

- `OK` — already supports GNOME 50, no change made
- `EDIT` — GNOME 50 was added to the supported versions
- `SKIP` — no `metadata.json` found, extension was skipped

## Notes

- Only affects **user extensions** (`~/.local/share/gnome-shell/extensions/`), not system-wide ones.
- The script only modifies `shell-version` in `metadata.json`, leaving all other fields untouched.
- A session restart (logout/login) is required for changes to take effect. The script will prompt you for this at the end.
