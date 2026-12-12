#!/bin/bash

base="$HOME/os-lab"
if [ -d "$base" ]; then
    echo "Directory already exists: $base"
else
    mkdir -p "$base"
    echo "Directory created: $base"
fi

for sub in docs data backup; do
    dir="$base/$sub"
    if [ -d "$dir" ]; then
        echo "Already exists: $dir"
    else
        mkdir -p "$dir"
        echo "Created: $dir"
    fi
done

for name in file1 file2 file3; do
    f="$base/docs/$name.txt"
    if [ -f "$f" ]; then
        echo "File already exists: $f"
    else
        echo "This is $name" > "$f"
        echo "created files: $f"
    fi
done

if [ -f "$base/docs/file1.txt" ]; then
    cp "$base/docs/file1.txt" "$base/data/"
    echo "Copied file1.txt to data"
fi

if [ -f "$base/docs/file2.txt" ]; then
    mv "$base/docs/file2.txt" "$base/backup/"
    echo "Moved file2.txt to backup"
fi

if [ -f "$base/docs/file3.txt" ]; then
    mv "$base/docs/file3.txt" "$base/docs/notes.txt"
    echo "Renamed file3.txt to notes.txt"
fi

echo " Directory structure "
tree "$base"

if [ -f "$base/data/file1.txt" ]; then
    rm -i "${base:?}/data/file1.txt"
    echo "Deleted test file: data/file1.txt"
fi

echo " Absolute vs relative path "
echo "Absolute path: $base/docs"
cd "$base" || exit 1
echo "Now in: $(pwd)"
echo "Relative path: docs"
ls docs
