#!/bin/bash
# Puts Surprise Me in ~/Applications and its files in ~/surprise-me.
set -e
src="$(cd "$(dirname "$0")" && pwd)"; dest="$HOME/surprise-me"
mkdir -p "$dest" "$HOME/Applications/Surprise Me.app"
[ "$src" = "$dest" ] || cp "$src/surprise.py" "$src/titles.json" "$dest/"
cp -R "$src/Surprise Me.app/" "$HOME/Applications/Surprise Me.app/"
echo "Done. Press Cmd+Space and type Surprise Me."
