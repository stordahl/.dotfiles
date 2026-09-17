#!/usr/bin/env bash

if [ $# -eq 0 ]; then
    echo "Error: No file provided"
    exit 1
fi

file="$1"

if [ ! -f "$file" ]; then
    echo "Error: File '$file' does not exist"
    exit 1
fi

if [[ "$file" != *.md ]]; then
    echo "Error: File '$file' is not a markdown file"
    exit 1
fi

cat "$file" | glow -
