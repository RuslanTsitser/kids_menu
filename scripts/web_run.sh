#!/usr/bin/env bash
# Запускает приложение из текущей папки в браузере.
# Пример: scripts/web_run.sh android 8101
set -euo pipefail

platform=${1:-ios}
port=${2:-8100}
env_file="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/env/web_$platform.json"

exec fvm flutter run -d web-server \
  --web-hostname localhost --web-port "$port" \
  --dart-define-from-file="$env_file"
