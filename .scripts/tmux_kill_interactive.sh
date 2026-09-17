#!/bin/bash

# Function to kill tmux sessions interactively
kill_tmux_sessions() {
    local session_name="$1"
    # Check if tmux is running
    #if ! tmux info &> /dev/null; then
        #echo "No tmux sessions found."
        #exit 1
    #fi

    # If session name is provided, use it directly
    if [ -n "$session_name" ]; then
        selected_sessions="$session_name"
    else
        # Select sessions to kill using fzf (multi-select enabled)
        selected_sessions=$(tmux ls 2>/dev/null | fzf \
            --height 40% \
            --reverse \
            --border rounded \
            --prompt 'Select tmux sessions to kill > ' \
            --multi \
            --preview 'echo {}' \
            --preview-window up:3:wrap \
            | sed 's/:.*//')
    fi

    # Exit if no sessions were selected
    if [ -z "$selected_sessions" ]; then
        echo "No sessions selected. Exiting."
        exit 0
    fi

    # Confirm before killing
    echo "The following sessions will be killed:"
    echo "$selected_sessions"
    read -p "Are you sure? (y/N) " confirm

    # Kill selected sessions if confirmed
    if [[ $confirm == [yY] || $confirm == [yY][eE][sS] ]]; then
        while IFS= read -r session; do
            tmux kill-session -t "$session"
            echo "Killed session: $session"
        done <<< "$selected_sessions"
    else
        echo "Operation cancelled."
    fi
}

# Parse command line arguments
if [ "$1" = "-s" ] || [ "$1" = "--session" ]; then
    if [ -z "$2" ]; then
        echo "Error: Session name required after $1"
        echo "Usage: $0 [-s|--session SESSION_NAME]"
        exit 1
    fi
    kill_tmux_sessions "$2"
elif [ -n "$1" ]; then
    echo "Unknown option: $1"
    echo "Usage: $0 [-s|--session SESSION_NAME]"
    exit 1
else
    kill_tmux_sessions
fi
