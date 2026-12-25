#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DIR"

git add -A -- backup

if ! git diff --cached --quiet -- backup; then
    git commit -m "Backup $(date '+%Y-%m-%d %H:%M')" -- backup
fi

git push
