#!/usr/bin/env bash

set -euo pipefail

sudo chown -R $(whoami): $HOME

echo 'eval "$(mise activate zsh)"' >>$HOME/.zshrc

mise trust
mise install -y

dotnet tool install -g csharpier
