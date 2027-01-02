#!/usr/bin/env bash
# Stop the resident ACE Music V1 Flash MLX engine
set -e
cd "$(dirname "$0")/.."
$HOME/hero/bin/acemusic service stop
