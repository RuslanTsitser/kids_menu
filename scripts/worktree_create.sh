#!/bin/bash
# scripts/worktree_create.sh fix/flow
dir=../kids_menu_worktrees/$1
git worktree add $dir $1 >&2 || git worktree add -b $1 $dir >&2
echo $dir
