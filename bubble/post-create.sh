#!/usr/bin/env bash

set -euo pipefail

MOUNT_DIRS=(
    "/commandhistory"
    $HOME/.mise
    $HOME/.pi
    $HOME/.dotnet
    $HOME/.nuget
)

for DIR in "${MOUNT_DIRS[@]}"; do
    sudo chown -R $(whoami): $DIR
done

touch /commandhistory/.zsh_history
rm -f $HOME/.zsh_history && ln -sf /commandhistory/.zsh_history $HOME/.zsh_history

echo 'eval "$(mise activate zsh)"' >>$HOME/.zshrc

mise trust
mise install -y

echo 'eval "$(fzf --zsh)"' >>$HOME/.zshrc
