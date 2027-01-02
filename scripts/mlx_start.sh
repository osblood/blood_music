#!/usr/bin/env bash
# Start the resident ACE Music V1 Flash MLX engine on http://127.0.0.1:23765
set -e
cd "$(dirname "$0")/.."
$HOME/hero/bin/acemusic service start --models "$HOME/hero/var/blood_music/models"
