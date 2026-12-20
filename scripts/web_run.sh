#!/bin/bash
# scripts/web_run.sh android 8101
fvm flutter run -d web-server --web-port ${2:-8100} \
  --dart-define-from-file=env/web_${1:-ios}.json
