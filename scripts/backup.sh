#!/bin/bash
source_dir="$HOME/os-lab/docs"
backup_dir="$HOME/os-lab/backup"
stamp=$(date +%Y%m%d_%H%M%S)

if [ ! -d "$source_dir" ]; then
    echo "Error: source directory not found: $source_dir"
    exit 1
fi

mkdir -p "$backup_dir"
archive="$backup_dir/docs_backup_$stamp.tar.gz"

tar -czf "$archive" -C "$HOME/os-lab" docs
if [ $? -eq 0 ]; then
    echo "Backup succeeded: $archive"
else
    echo "Backup FAILED"
    exit 1
fi

restore_dir="$HOME/os-lab/restore_test"
mkdir -p "$restore_dir"

echo "--- Archive contents ---"
tar -tzf "$archive"

tar -xzf "$archive" -C "$restore_dir" docs/notes.txt
if [ $? -eq 0 ]; then
    echo "Restored docs/notes.txt to $restore_dir"
else
    echo "Restore FAILED"
fi
ls -R "$restore_dir"
