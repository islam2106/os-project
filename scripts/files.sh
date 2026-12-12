#!/bin/bash
base="$HOME/os-lab"
if [ -d "$base" ]; then
    echo "Directory already exists: $base"
else
    mkdir -p "$base"
    echo "Directory created: $base"
fi
