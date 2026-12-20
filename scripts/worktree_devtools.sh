#!/bin/bash
# scripts/worktree_devtools.sh ../kids_menu_worktrees/fix/flow
# Адрес появляется, когда приложение открыто в браузере.
ws=$(cat $1/.dart_tool/vmservice.txt)
http=${ws/ws:/http:}
open "${http%ws}devtools/${2:-inspector}?uri=$ws"
