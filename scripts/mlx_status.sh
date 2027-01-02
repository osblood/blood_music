#!/usr/bin/env bash
# Check readiness of the local MLX engine
set -e
cd "$(dirname "$0")/.."
curl -sS http://127.0.0.1:23765/api/info || echo '{"readiness":"offline"}'
