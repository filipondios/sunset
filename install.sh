#!/bin/sh
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
src="$script_dir/sunset.json"
themes_dir="${XDG_CONFIG_HOME:-$HOME/.config}/zed/themes"
dest="$themes_dir/sunset.json"

usage() {
    cat <<EOF
Usage: $0 [--install-copy | --install-link]

  --install-copy   Copy sunset.json into the Zed themes directory
  --install-link   Symlink sunset.json into the Zed themes directory
EOF
}

case "${1:-}" in
    --install-copy) mode=copy ;;
    --install-link) mode=link ;;
    *) usage; exit 1 ;;
esac

[ -f "$src" ] || { echo "Missing $src" >&2; exit 1; }
mkdir -p "$themes_dir"

case "$mode" in
    copy)
        if [ -L "$dest" ]; then rm "$dest"; fi
        cp "$src" "$dest"
        echo "Copied $src -> $dest"
        ;;
    link)
        if [ -e "$dest" ] && [ ! -L "$dest" ]; then
            echo "$dest already exists; remove it before linking" >&2
            exit 1
        fi
        ln -sfn "$src" "$dest"
        echo "Linked $src -> $dest"
        ;;
esac
