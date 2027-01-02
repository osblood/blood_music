#!/usr/bin/env bash
# Install acemusic Apple MLX engine + download ~13 GB Flash weights into ~/hero/var/blood_music/models
set -e
cd "$(dirname "$0")/.."
mkdir -p "$HOME/hero/bin" "$HOME/hero/var/blood_music/models"
(
    set +e
    if [ ! -x "$HOME/hero/bin/acemusic" ]; then
        curl -fsSL https://github.com/ACE-Music/ACE-Music-V1-Flash/releases/latest/download/install.sh | ACEMUSIC_INSTALL_DIR="$HOME/hero/bin" sh
    fi
)
$HOME/hero/bin/acemusic setup
$HOME/hero/bin/acemusic download --models "$HOME/hero/var/blood_music/models"
