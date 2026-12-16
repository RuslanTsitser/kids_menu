#!/usr/bin/env bash
# Запускает ветку в отдельной папке и на отдельном порту, не трогая текущую.
# Пример: scripts/worktree_run.sh step-1-web-ready 8102 android
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Использование: $0 <ветка> <порт> [ios|android]" >&2
  exit 1
fi

branch=$1
port=$2
platform=${3:-ios}
root=$(git rev-parse --show-toplevel)
dir="$(dirname "$root")/$(basename "$root")_worktrees/$branch"

if [[ ! -d $dir ]]; then
  git -C "$root" worktree add "$dir" "$branch"
fi

cd "$dir"
fvm flutter pub get
exec fvm flutter run -d web-server \
  --web-hostname localhost --web-port "$port" \
  --dart-define=WEB_PLATFORM="$platform"
