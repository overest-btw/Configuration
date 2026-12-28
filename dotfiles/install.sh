#!/usr/bin/env bash
shopt -s dotglob nullglob

dotfiles="$HOME/Configuration/dotfiles"

link_files() {
    local src dst
    for src in "$1"/*; do
        [[ $src == "$dotfiles/install.sh" || $src == "$dotfiles/.config" ]] && continue
        dst="$2/${src##*/}"

        if [[ -L $dst ]]; then
            ln -sfT "$src" "$dst" && echo "Replaced symlink $dst -> $src"
        elif [[ -e $dst ]]; then
            echo "Warning: $dst already exists, skipping" >&2
        else
            ln -sT "$src" "$dst" && echo "Created symlink $dst -> $src"
        fi
    done
}

link_files "$dotfiles" "$HOME"
mkdir -p "$HOME/.config" || exit 1
link_files "$dotfiles/.config" "$HOME/.config"