#!/bin/bash
# scripts/worktree_web.sh fix/flow 8104 android
cd ../kids_menu_worktrees/$1
fvm flutter run -d web-server --web-port $2 \
  --dart-define-from-file=env/web_${3:-ios}.json \
  --vmservice-out-file=.dart_tool/vmservice.txt
