#!/usr/bin/env bash
# Запускает ветку в отдельной папке и на отдельном порту, не трогая текущую.
# Если ветки нет, создаёт её от текущего коммита.
# Пример: scripts/worktree_run.sh feature/menu-screen 8102 android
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
  if git -C "$root" show-ref --verify --quiet "refs/heads/$branch"; then
    git -C "$root" worktree add "$dir" "$branch"
  else
    git -C "$root" worktree add -b "$branch" "$dir"
  fi
fi

cd "$dir"
fvm flutter pub get
exec "$root/scripts/web_run.sh" "$platform" "$port"
