#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$DIR/backup"
SOURCE="$DIR/dotfiles"

# Check if exist a backup dir
if [ ! -d "$BACKUP" ]; then
    echo "No backup folder found. Create one." >&2
    exit 1
fi

# Cp original files from symlinks into backup dir
while IFS= read -r -d '' item; do
    relative="${item#"$SOURCE"/}"
    destination="$BACKUP/$relative"
    temporary="$destination.tmp"

    # Check for any broken or lost files
    if [ ! -e "$item" ]; then
        echo "skipped (broken link): $relative"
        continue
    fi

    mkdir -p "$(dirname "$destination")"
    rm -rf -- "$temporary"
    cp -rL -- "$item" "$temporary"
    rm -rf -- "$destination"
    mv -- "$temporary" "$destination"
    echo "saved: $relative"
done < <(find "$SOURCE" \( -type l -o -type f \) -print0)

# Install dotfiles from backup dir
while IFS= read -r -d '' file; do
    relative="${file#"$BACKUP"/}"
    destination="$HOME/$relative"

    mkdir -p "$(dirname "$destination")"
    cp -p -- "$file" "$destination"
    echo "installed: $relative"
done < <(find "$BACKUP" -type f -print0)

echo "Dotfiles applied"
