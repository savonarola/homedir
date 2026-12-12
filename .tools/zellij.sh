#!/bin/bash

# SSH commands can skip the interactive shell's PATH setup.
export PATH="$PATH:$HOME/.local/bin"

sessions=$(zellij list-sessions --no-formatting 2>/dev/null | grep -v ' (EXITED')

if [[ -z "$sessions" ]]; then
    exec zellij
elif [[ "$sessions" != *$'\n'* ]]; then
    session=$sessions
elif command -v fzf >/dev/null; then
    session=$(printf '%s\n' "$sessions" | fzf --height 40% --reverse) || exit 0
else
    echo "Multiple sessions exist. Use 'zellij attach <session>'" >&2
    printf 'Available sessions:\n%s\n' "$sessions" >&2
    exit 1
fi

if [[ -n "$session" ]]; then
    exec zellij attach "${session% \[Created *}"
fi
