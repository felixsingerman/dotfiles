#!/bin/bash
# Symlink the tracked dotfiles into $HOME, backing up whatever is already there.
set -euo pipefail
REPO="$(cd "$(dirname "$0")" && pwd)"
BACKUP="$HOME/.dotfiles-backup-$(date +%Y-%m-%d-%H%M%S)"

cd "$REPO/home"
find . -type f | sed 's#^\./##' | while read -r rel; do
    target="$HOME/$rel"
    if [ -L "$target" ]; then
        rm "$target"
    elif [ -e "$target" ]; then
        mkdir -p "$BACKUP/$(dirname "$rel")"
        mv "$target" "$BACKUP/$rel"
        echo "backed up $rel"
    fi
    mkdir -p "$(dirname "$target")"
    ln -s "$REPO/home/$rel" "$target"
    echo "linked   $rel"
done

[ -d "$BACKUP" ] && echo "previous files kept in $BACKUP"
echo "done — open a new terminal for the shell config to take effect"
