#!/bin/sh
DIR_NAME=${PWD##*/}
DIR_NAME=${DIR_NAME#.}

NO_ATTACH=false
if [ "$1" = "--bare" ]; then
    shift
    if [ $# -gt 0 ]; then
        tmux new -s "$@"
    else
        tmux new -s $DIR_NAME
    fi
    exit 0
elif [ "$1" = "--no-attach" ]; then
    NO_ATTACH=true
    shift
fi

SESSION_NAME=$DIR_NAME
if [ $# -gt 0 ]; then
    SESSION_NAME="$@"
fi

# Create detached session
tmux new-session -d -s "$SESSION_NAME"

# First window: start neovim
tmux send-keys -t "$SESSION_NAME:1" "nvim" C-m

# Second window: shell (default)
tmux new-window -t "$SESSION_NAME" -n shell

# Third window: opencode
tmux new-window -t "$SESSION_NAME" -n opencode
tmux send-keys -t "$SESSION_NAME:3" "opencode" C-m

# Select first window
tmux select-window -t "$SESSION_NAME:1"

# Attach to session (unless --no-attach)
if [ "$NO_ATTACH" = false ]; then
    tmux attach -t "$SESSION_NAME"
fi

