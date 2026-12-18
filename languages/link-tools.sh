#!/bin/sh
# Keep the paths that standalone installers used to own pointing at mise's
# copies: ~/.local/bin/{uv,uvx} (uv's installer) and ~/.bun/bin/{bun,bunx}
# (bun's installer, also the home of bun's global packages). Services, cron
# jobs and plugins that start these by absolute path keep working, and always
# run the version mise manages.
#
# Each link goes through mise's `latest` install link, which every upgrade
# moves. Runs before tools are installed, so a new link may dangle until
# `mise install` finishes. A symlink is replaced; a regular file is left alone
# with a warning (remove the old standalone install first).
set -eu
installs="${MISE_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/mise}/installs"
arch=$(uname -m)
link() {
    target=$1 dest=$2
    mkdir -p "$(dirname "$dest")"
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
        echo "languages: $dest is a regular file; left alone" >&2
        return 0
    fi
    if [ "$(readlink "$dest" 2>/dev/null || true)" != "$target" ]; then
        ln -sfn "$target" "$dest"
        echo "languages: $dest -> $target"
    fi
}
link "$installs/uv/latest/uv-$arch-unknown-linux-gnu/uv" "$HOME/.local/bin/uv"
link "$installs/uv/latest/uv-$arch-unknown-linux-gnu/uvx" "$HOME/.local/bin/uvx"
link "$installs/bun/latest/bin/bun" "$HOME/.bun/bin/bun"
link "$installs/bun/latest/bin/bun" "$HOME/.bun/bin/bunx"
